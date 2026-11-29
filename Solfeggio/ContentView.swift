import SwiftUI

private enum Theme {
    static let accent = Color(red: 0.56, green: 0.64, blue: 0.96)     // sanftes Indigo
    static let accentSoft = Color(red: 0.56, green: 0.64, blue: 0.96).opacity(0.18)
    static let surface = Color.white.opacity(0.07)
    static let textSecondary = Color.white.opacity(0.6)
}

struct ContentView: View {
    @Environment(PlayerModel.self) private var model
    @State private var customText = ""
    @State private var customInvalid = false
    @FocusState private var customFocused: Bool

    private let presetColumns = [GridItem(.flexible(), spacing: 12), GridItem(.flexible(), spacing: 12)]
    private let timerColumns = Array(repeating: GridItem(.flexible(), spacing: 10), count: 3)

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            ScrollView {
                VStack(spacing: 32) {
                    frequencyDisplay
                    playButton
                    volumeControl
                    timerSection
                    presetSection
                    customSection
                    infoText
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 24)
            }
            .scrollDismissesKeyboard(.interactively)
        }
    }

    // MARK: Anzeige

    private var frequencyDisplay: some View {
        VStack(spacing: 0) {
            Text(Frequency.display(model.frequency))
                .font(.system(size: 96, weight: .thin, design: .rounded))
                .monospacedDigit()
                .minimumScaleFactor(0.5)
                .lineLimit(1)
                .foregroundStyle(.white)
                .contentTransition(.numericText())
                .animation(.easeInOut(duration: 0.3), value: model.frequency)
            Text("Hz")
                .font(.system(size: 28, weight: .light, design: .rounded))
                .foregroundStyle(Theme.accent)
            Text(statusText)
                .font(.callout)
                .foregroundStyle(Theme.textSecondary)
                .padding(.top, 10)
                .frame(minHeight: 24)
        }
        .frame(maxWidth: .infinity)
        .accessibilityElement(children: .combine)
        .accessibilityLabel("Frequenz \(Frequency.display(model.frequency)) Hertz, \(model.isPlaying ? "läuft" : "pausiert")")
    }

    private var statusText: String {
        if let error = model.errorMessage { return error }
        guard model.isPlaying else { return "Pausiert" }
        if model.isFadingOut { return "Ton blendet aus …" }
        if let remaining = model.remaining { return "Noch \(Self.format(remaining))" }
        return "Läuft"
    }

    private static func format(_ seconds: TimeInterval) -> String {
        let total = max(Int(seconds.rounded(.up)), 0)
        return String(format: "%d:%02d", total / 60, total % 60)
    }

    // MARK: Bedienung

    private var playButton: some View {
        Button {
            model.togglePlayback()
        } label: {
            Image(systemName: model.isPlaying ? "pause.fill" : "play.fill")
                .font(.system(size: 44, weight: .regular))
                .foregroundStyle(.white)
                .frame(width: 120, height: 120)
                .background(Circle().fill(Theme.accent.opacity(0.35)))
                .overlay(Circle().stroke(Theme.accent.opacity(0.8), lineWidth: 2))
        }
        .accessibilityLabel(model.isPlaying ? "Pause" : "Abspielen")
    }

    private var volumeControl: some View {
        HStack(spacing: 14) {
            Image(systemName: "speaker.fill")
                .foregroundStyle(Theme.textSecondary)
            Slider(
                value: Binding(get: { model.volume }, set: { model.setVolume($0) }),
                in: 0...1
            )
            .tint(Theme.accent)
            .accessibilityLabel("Lautstärke")
            Image(systemName: "speaker.wave.3.fill")
                .foregroundStyle(Theme.textSecondary)
        }
    }

    private var timerSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            sectionTitle("Timer")
            LazyVGrid(columns: timerColumns, spacing: 10) {
                ForEach(PlayerModel.timerOptions, id: \.self) { minutes in
                    let selected = model.timerMinutes == minutes
                    Button {
                        model.setTimer(minutes: minutes)
                    } label: {
                        Text(minutes.map { "\($0) Min" } ?? "Endlos")
                            .font(.title3)
                            .frame(maxWidth: .infinity, minHeight: 48)
                            .foregroundStyle(selected ? Color.white : Theme.textSecondary)
                            .background(RoundedRectangle(cornerRadius: 14).fill(selected ? Theme.accentSoft : Theme.surface))
                            .overlay(RoundedRectangle(cornerRadius: 14).stroke(selected ? Theme.accent : .clear, lineWidth: 1.5))
                    }
                    .accessibilityAddTraits(selected ? .isSelected : [])
                }
            }
            Text("Der Ton blendet in den letzten 30 Sekunden sanft aus.")
                .font(.footnote)
                .foregroundStyle(Theme.textSecondary)
        }
    }

    private var presetSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            sectionTitle("Frequenzen")
            LazyVGrid(columns: presetColumns, spacing: 12) {
                ForEach(Frequency.presets, id: \.self) { value in
                    let selected = model.frequency == value
                    Button {
                        customFocused = false
                        model.setFrequency(value)
                        model.play()
                    } label: {
                        VStack(spacing: 0) {
                            Text(Frequency.display(value))
                                .font(.system(size: 38, weight: .light, design: .rounded))
                                .monospacedDigit()
                            Text("Hz")
                                .font(.callout)
                                .foregroundStyle(Theme.accent)
                        }
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity, minHeight: 88)
                        .background(RoundedRectangle(cornerRadius: 18).fill(selected ? Theme.accentSoft : Theme.surface))
                        .overlay(RoundedRectangle(cornerRadius: 18).stroke(selected ? Theme.accent : .clear, lineWidth: 1.5))
                    }
                    .accessibilityLabel("\(Frequency.display(value)) Hertz")
                    .accessibilityAddTraits(selected ? .isSelected : [])
                }
            }
        }
    }

    private var customSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            sectionTitle("Eigene Frequenz")
            HStack(spacing: 12) {
                TextField("z. B. 432,0", text: $customText)
                    .keyboardType(.decimalPad)
                    .focused($customFocused)
                    .font(.title2)
                    .padding(.horizontal, 16)
                    .frame(height: 56)
                    .background(RoundedRectangle(cornerRadius: 14).fill(Theme.surface))
                    .overlay(RoundedRectangle(cornerRadius: 14).stroke(customInvalid ? Color.orange : .clear, lineWidth: 1.5))
                    .accessibilityLabel("Eigene Frequenz in Hertz")
                    .onChange(of: customText) { _, _ in customInvalid = false }
                Button("Abspielen", action: applyCustom)
                    .font(.title3)
                    .foregroundStyle(.white)
                    .padding(.horizontal, 18)
                    .frame(height: 56)
                    .background(RoundedRectangle(cornerRadius: 14).fill(Theme.accent.opacity(0.35)))
            }
            Text(customInvalid ? "Bitte einen Wert zwischen 20 und 20 000 Hz eingeben." : "20 bis 20 000 Hz, Komma oder Punkt.")
                .font(.footnote)
                .foregroundStyle(customInvalid ? Color.orange : Theme.textSecondary)
        }
        .toolbar {
            ToolbarItemGroup(placement: .keyboard) {
                Spacer()
                Button("Fertig") { customFocused = false }
            }
        }
    }

    private func applyCustom() {
        guard let value = Frequency.parse(customText) else {
            customInvalid = true
            return
        }
        customFocused = false
        customInvalid = false
        model.setFrequency(value)
        model.play()
    }

    private var infoText: some View {
        Text("Frequenzen sind kein medizinisches Heilmittel, sondern ein Entspannungsinstrument.")
            .font(.footnote)
            .multilineTextAlignment(.center)
            .foregroundStyle(Theme.textSecondary)
            .padding(.top, 8)
    }

    private func sectionTitle(_ text: String) -> some View {
        Text(text)
            .font(.headline)
            .foregroundStyle(Theme.textSecondary)
    }
}
