import AVFoundation
import MediaPlayer
import Observation

/// Zustand und Steuerung der App: Wiedergabe, Frequenz, Lautstärke, Timer,
/// Sperrbildschirm-Bedienung und Wiederanlauf nach Unterbrechungen.
@MainActor
@Observable
final class PlayerModel {
    static let timerOptions: [Int?] = [15, 30, 45, 60, 90, nil]
    static let fadeOutSeconds: Double = 30

    // MARK: Zustand für die Oberfläche

    private(set) var frequency: Double
    private(set) var isPlaying = false
    private(set) var volume: Double
    private(set) var timerMinutes: Int?
    private(set) var remaining: TimeInterval?
    private(set) var isFadingOut = false
    private(set) var errorMessage: String?

    // MARK: Intern

    @ObservationIgnored private let engine = ToneEngine()
    @ObservationIgnored private let defaults = UserDefaults.standard
    @ObservationIgnored private var endDate: Date?
    @ObservationIgnored private var ticker: Timer?
    @ObservationIgnored private var swapTask: Task<Void, Never>?
    @ObservationIgnored private var isSwapping = false
    @ObservationIgnored private var pauseTask: Task<Void, Never>?
    @ObservationIgnored private var observers: [NSObjectProtocol] = []

    private enum Key {
        static let frequency = "lastFrequency"
        static let volume = "volume"
        static let timer = "timerMinutes"   // 0 = Endlos
    }

    init() {
        let savedFrequency = UserDefaults.standard.double(forKey: Key.frequency)
        frequency = Frequency.range.contains(savedFrequency) ? savedFrequency : 432

        let savedVolume = UserDefaults.standard.object(forKey: Key.volume) as? Double ?? 0.5
        volume = min(max(savedVolume, 0), 1)

        if let savedTimer = UserDefaults.standard.object(forKey: Key.timer) as? Int {
            timerMinutes = savedTimer == 0 ? nil : savedTimer
        } else {
            timerMinutes = 30
        }

        try? AVAudioSession.sharedInstance().setCategory(.playback, mode: .default)
        setupRemoteCommands()
        setupObservers()
        engine.onConfigurationChange = { [weak self] in
            MainActor.assumeIsolated { _ = self?.handleConfigurationChange() }
        }
        updateNowPlaying()
    }

    // MARK: Wiedergabe

    func play() {
        guard !isPlaying else { return }
        pauseTask?.cancel()
        swapTask?.cancel()
        isSwapping = false
        errorMessage = nil

        do {
            let session = AVAudioSession.sharedInstance()
            try session.setCategory(.playback, mode: .default)
            try session.setActive(true)

            let wasRunning = engine.isRunning   // Ausblenden der vorherigen Pause läuft noch
            if !wasRunning { engine.silence() }
            try engine.start()

            isPlaying = true
            if wasRunning && engine.frequency != frequency {
                swapFrequencyGently()
            } else {
                engine.setFrequency(frequency)
                applyTargetGain(duration: wasRunning ? 0.2 : 1.0)
            }
            armTimer()
            updateNowPlaying()
        } catch {
            isPlaying = false
            errorMessage = "Der Ton konnte nicht gestartet werden."
            updateNowPlaying()
        }
    }

    func pause() {
        guard isPlaying else { return }
        isPlaying = false
        isFadingOut = false
        stopTicker()
        remaining = nil
        swapTask?.cancel()
        isSwapping = false
        engine.ramp(to: 0, duration: 0.4)
        pauseTask?.cancel()
        pauseTask = Task { [weak self] in
            try? await Task.sleep(nanoseconds: 450_000_000)
            guard let self, !Task.isCancelled, !self.isPlaying else { return }
            self.engine.pause()
        }
        updateNowPlaying()
    }

    func togglePlayback() {
        isPlaying ? pause() : play()
    }

    // MARK: Frequenz

    func setFrequency(_ value: Double) {
        guard Frequency.range.contains(value) else { return }
        frequency = value
        defaults.set(value, forKey: Key.frequency)
        if isPlaying { swapFrequencyGently() }
        updateNowPlaying()
    }

    /// Kurz ausblenden, Frequenz tauschen, wieder einblenden.
    private func swapFrequencyGently() {
        swapTask?.cancel()
        isSwapping = true
        engine.ramp(to: 0, duration: 0.12)
        swapTask = Task { [weak self] in
            try? await Task.sleep(nanoseconds: 160_000_000)
            guard let self, !Task.isCancelled else { return }
            self.isSwapping = false
            self.engine.setFrequency(self.frequency)
            if self.isPlaying { self.applyTargetGain(duration: 0.2) }
        }
    }

    // MARK: Lautstärke

    func setVolume(_ value: Double) {
        volume = min(max(value, 0), 1)
        defaults.set(volume, forKey: Key.volume)
        // Während eines Frequenzwechsels übernimmt dieser die neue Lautstärke selbst.
        if isPlaying && !isFadingOut && !isSwapping {
            engine.ramp(to: targetGain, duration: 0.05)
        }
    }

    /// Wahrnehmungsnähere Kennlinie (quadratisch) mit etwas Reserve gegen Übersteuern.
    private var targetGain: Float {
        Float(volume * volume * 0.9)
    }

    private func applyTargetGain(duration: Double) {
        if isFadingOut, let end = endDate {
            engine.ramp(to: 0, duration: max(end.timeIntervalSinceNow, 0.1))
        } else {
            engine.ramp(to: targetGain, duration: duration)
        }
    }

    // MARK: Timer

    func setTimer(minutes: Int?) {
        timerMinutes = minutes
        defaults.set(minutes ?? 0, forKey: Key.timer)
        if isPlaying { armTimer() }
    }

    private func armTimer() {
        let wasFadingOut = isFadingOut
        isFadingOut = false
        stopTicker()
        guard let minutes = timerMinutes else {
            endDate = nil
            remaining = nil
            if wasFadingOut { applyTargetGain(duration: 0.5) }
            return
        }
        let end = Date().addingTimeInterval(Double(minutes) * 60)
        endDate = end
        remaining = end.timeIntervalSinceNow
        if wasFadingOut { applyTargetGain(duration: 0.5) }
        let timer = Timer(timeInterval: 0.5, repeats: true) { [weak self] _ in
            MainActor.assumeIsolated { _ = self?.tick() }
        }
        RunLoop.main.add(timer, forMode: .common)
        ticker = timer
    }

    private func stopTicker() {
        ticker?.invalidate()
        ticker = nil
        endDate = nil
    }

    private func tick() {
        guard isPlaying, let end = endDate else { return }
        let left = end.timeIntervalSinceNow
        if left <= 0 {
            pause()
            return
        }
        remaining = left
        if left <= Self.fadeOutSeconds && !isFadingOut {
            isFadingOut = true
            engine.ramp(to: 0, duration: left)
        }
    }

    // MARK: Sperrbildschirm und Kontrollzentrum

    private func setupRemoteCommands() {
        let center = MPRemoteCommandCenter.shared()
        center.playCommand.isEnabled = true
        center.pauseCommand.isEnabled = true
        center.togglePlayPauseCommand.isEnabled = true
        center.playCommand.addTarget { [weak self] _ in
            Task { @MainActor in self?.play() }
            return .success
        }
        center.pauseCommand.addTarget { [weak self] _ in
            Task { @MainActor in self?.pause() }
            return .success
        }
        center.togglePlayPauseCommand.addTarget { [weak self] _ in
            Task { @MainActor in self?.togglePlayback() }
            return .success
        }
        center.nextTrackCommand.isEnabled = false
        center.previousTrackCommand.isEnabled = false
        center.skipForwardCommand.isEnabled = false
        center.skipBackwardCommand.isEnabled = false
        center.seekForwardCommand.isEnabled = false
        center.seekBackwardCommand.isEnabled = false
        center.changePlaybackPositionCommand.isEnabled = false
    }

    private func updateNowPlaying() {
        let info: [String: Any] = [
            MPMediaItemPropertyTitle: "\(Frequency.display(frequency)) Hz",
            MPMediaItemPropertyArtist: "Solfeggio",
            MPNowPlayingInfoPropertyPlaybackRate: isPlaying ? 1.0 : 0.0,
            MPNowPlayingInfoPropertyIsLiveStream: true
        ]
        let center = MPNowPlayingInfoCenter.default()
        center.nowPlayingInfo = info
        center.playbackState = isPlaying ? .playing : .paused
    }

    // MARK: Unterbrechungen

    private func setupObservers() {
        let center = NotificationCenter.default
        let session = AVAudioSession.sharedInstance()

        observers.append(center.addObserver(
            forName: AVAudioSession.interruptionNotification, object: session, queue: .main
        ) { [weak self] note in
            let typeValue = note.userInfo?[AVAudioSessionInterruptionTypeKey] as? UInt
            let optionValue = note.userInfo?[AVAudioSessionInterruptionOptionKey] as? UInt
            MainActor.assumeIsolated { _ = self?.handleInterruption(typeValue, optionValue) }
        })

        observers.append(center.addObserver(
            forName: AVAudioSession.routeChangeNotification, object: session, queue: .main
        ) { [weak self] note in
            let reasonValue = note.userInfo?[AVAudioSessionRouteChangeReasonKey] as? UInt
            MainActor.assumeIsolated { _ = self?.handleRouteChange(reasonValue) }
        })
    }

    private func handleInterruption(_ typeValue: UInt?, _ optionValue: UInt?) {
        guard let typeValue, let type = AVAudioSession.InterruptionType(rawValue: typeValue) else { return }
        switch type {
        case .began:
            // Das System hat die Engine bereits angehalten.
            guard isPlaying else { return }
            isPlaying = false
            isFadingOut = false
            stopTicker()
            remaining = nil
            swapTask?.cancel()
            isSwapping = false
            pauseTask?.cancel()
            updateNowPlaying()
        case .ended:
            let options = AVAudioSession.InterruptionOptions(rawValue: optionValue ?? 0)
            if options.contains(.shouldResume) { play() }
        @unknown default:
            break
        }
    }

    private func handleRouteChange(_ reasonValue: UInt?) {
        guard let reasonValue,
              let reason = AVAudioSession.RouteChangeReason(rawValue: reasonValue),
              reason == .oldDeviceUnavailable else { return }
        // Kopfhörer oder Bluetooth getrennt: nicht plötzlich über den Lautsprecher weiterspielen.
        pause()
    }

    private func handleConfigurationChange() {
        guard isPlaying else { return }
        do {
            try engine.start()   // baut den Graphen mit der neuen Samplerate neu auf
        } catch {
            isPlaying = false
            isFadingOut = false
            stopTicker()
            remaining = nil
            errorMessage = "Die Wiedergabe wurde unterbrochen. Bitte erneut starten."
            updateNowPlaying()
        }
    }
}
