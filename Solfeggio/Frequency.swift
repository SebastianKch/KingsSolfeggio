import Foundation

/// Frequenzbereich, Presets sowie Ein- und Ausgabeformat.
enum Frequency {
    static let range: ClosedRange<Double> = 20...20_000
    static let presets: [Double] = [174, 285, 396, 417, 432, 528, 639, 741, 852, 963]

    /// Liest eine Eingabe wie "432", "432.0", "432,5" oder "432 Hz".
    /// Gibt `nil` zurück, wenn der Wert ungültig oder ausserhalb von 20–20 000 Hz ist.
    static func parse(_ text: String) -> Double? {
        var t = text.trimmingCharacters(in: .whitespacesAndNewlines)
        t = t.replacingOccurrences(of: "Hz", with: "", options: .caseInsensitive)
        t = t.trimmingCharacters(in: .whitespacesAndNewlines)
        t = t.replacingOccurrences(of: ",", with: ".")
        guard !t.isEmpty,
              t.allSatisfy({ ("0"..."9").contains($0) || $0 == "." }),
              t.filter({ $0 == "." }).count <= 1,
              let value = Double(t),
              range.contains(value) else { return nil }
        return value
    }

    /// Anzeige mit Dezimalkomma, ohne überflüssige Nullen ("432", "432,5", "432,125").
    static func display(_ value: Double) -> String {
        var s = String(format: "%.3f", value)
        while s.hasSuffix("0") { s.removeLast() }
        if s.hasSuffix(".") { s.removeLast() }
        return s.replacingOccurrences(of: ".", with: ",")
    }
}
