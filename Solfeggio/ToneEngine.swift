import AVFoundation

/// Erzeugt einen reinen Sinuston in Echtzeit (kein Sample, keine Audiodatei).
///
/// - Die Phase wird als `Double` akkumuliert (Zyklen pro Sample = Frequenz / Samplerate),
///   dadurch bleibt die Frequenz exakt.
/// - Die Lautstärke läuft pro Sample linear auf einen Zielwert zu (`ramp`), so gibt es
///   weder beim Starten, Pausieren noch beim Frequenzwechsel Knackser.
/// - Der Render-Callback greift ohne Sperren auf einen gemeinsamen Zustand zu. Die Felder
///   sind einzeln ausgerichtete 32-/64-Bit-Werte, jedes Feld wird nur von einer Seite
///   geschrieben (Phase und aktuelle Lautstärke vom Audio-Thread, der Rest vom Hauptthread).
final class ToneEngine {
    private struct RenderState {
        var phase: Double = 0          // 0..<1, nur Audio-Thread
        var gain: Float = 0            // aktuelle Lautstärke, nur Audio-Thread (im Stillstand: Hauptthread)
        var frequency: Double = 432    // Hauptthread
        var sampleRate: Double = 48_000
        var targetGain: Float = 0      // Hauptthread
        var step: Float = 1            // Änderung pro Sample, Hauptthread
    }

    private let state = UnsafeMutablePointer<RenderState>.allocate(capacity: 1)
    private let engine = AVAudioEngine()
    private var sourceNode: AVAudioSourceNode?
    private var configObserver: NSObjectProtocol?

    /// Wird aufgerufen, wenn das System die Audio-Konfiguration ändert (z. B. Kopfhörer, Bluetooth).
    var onConfigurationChange: (() -> Void)?

    var isRunning: Bool { engine.isRunning }
    var frequency: Double { state.pointee.frequency }

    init() {
        state.initialize(to: RenderState())
        observeConfiguration()
    }

    deinit {
        if let configObserver { NotificationCenter.default.removeObserver(configObserver) }
        engine.stop()
        state.deallocate()
    }

    // MARK: Steuerung

    func setFrequency(_ value: Double) {
        state.pointee.frequency = value
    }

    /// Fährt die Lautstärke linear in `duration` Sekunden auf `target` (0...1).
    func ramp(to target: Float, duration: Double) {
        let samples = max(duration * state.pointee.sampleRate, 1)
        let distance = abs(Double(target) - Double(state.pointee.gain))
        state.pointee.step = Float(max(distance / samples, 1e-9))
        state.pointee.targetGain = target
    }

    /// Setzt die Lautstärke sofort auf 0. Nur aufrufen, solange die Engine nicht läuft.
    func silence() {
        guard !engine.isRunning else { return }
        state.pointee.gain = 0
        state.pointee.targetGain = 0
    }

    func start() throws {
        guard !engine.isRunning else { return }
        buildGraph()
        engine.prepare()
        try engine.start()
    }

    func pause() {
        engine.pause()
    }

    // MARK: Aufbau

    private func buildGraph() {
        if let sourceNode {
            engine.detach(sourceNode)
            self.sourceNode = nil
        }
        let hardwareRate = engine.outputNode.outputFormat(forBus: 0).sampleRate
        let rate = hardwareRate > 0 ? hardwareRate : 48_000
        state.pointee.sampleRate = rate
        guard let format = AVAudioFormat(standardFormatWithSampleRate: rate, channels: 1) else { return }

        let s = state
        let node = AVAudioSourceNode(format: format) { _, _, frameCount, audioBufferList -> OSStatus in
            let buffers = UnsafeMutableAudioBufferListPointer(audioBufferList)
            guard let first = buffers.first, let data = first.mData else { return noErr }
            let out = data.assumingMemoryBound(to: Float.self)

            var phase = s.pointee.phase
            var gain = s.pointee.gain
            let increment = s.pointee.frequency / s.pointee.sampleRate
            let target = s.pointee.targetGain
            let step = s.pointee.step
            let twoPi = 2.0 * Double.pi

            for i in 0..<Int(frameCount) {
                if gain < target {
                    gain = min(gain + step, target)
                } else if gain > target {
                    gain = max(gain - step, target)
                }
                out[i] = Float(sin(phase * twoPi)) * gain
                phase += increment
                if phase >= 1.0 { phase -= 1.0 }
            }

            s.pointee.phase = phase
            s.pointee.gain = gain

            if buffers.count > 1 {
                for b in 1..<buffers.count {
                    if let other = buffers[b].mData {
                        memcpy(other, data, Int(frameCount) * MemoryLayout<Float>.size)
                    }
                }
            }
            return noErr
        }

        engine.attach(node)
        engine.connect(node, to: engine.mainMixerNode, format: format)
        sourceNode = node
    }

    private func observeConfiguration() {
        configObserver = NotificationCenter.default.addObserver(
            forName: .AVAudioEngineConfigurationChange,
            object: engine,
            queue: .main
        ) { [weak self] _ in
            self?.onConfigurationChange?()
        }
    }
}
