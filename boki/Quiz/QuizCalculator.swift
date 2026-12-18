import Foundation

/// 四則演算は卓上電卓と同じく入力順。表示用の区切りや丸めは計算に使わない。
struct QuizCalculator {
    private var input = "0"
    private var accumulator: Decimal?
    private var operation: String?
    private var waiting = false
    private var replaceInput = false
    private var error: String?
    private var lastExpression = ""
    private(set) var history: [String] = []

    private static let locale = Locale(identifier: "en_US_POSIX")
    private var value: Decimal { Decimal(string: input, locale: Self.locale) ?? 0 }
    private static func format(_ number: Decimal) -> String {
        number.formatted(.number.locale(Locale(identifier: "en_US")).grouping(.automatic).precision(.significantDigits(1...16)))
    }
    var display: String {
        if let error { return error }
        if replaceInput { return Self.format(value) }
        let parts = input.components(separatedBy: ".")
        let digits = parts[0].filter(\.isNumber)
        var result = input.hasPrefix("-") ? "−" : ""
        for (offset, digit) in digits.enumerated() {
            if offset > 0 && (digits.count - offset).isMultiple(of: 3) { result += "," }
            result.append(digit)
        }
        return parts.count > 1 ? result + "." + parts[1] : result
    }
    var expression: String {
        if let operation, let accumulator { return Self.format(accumulator) + " " + operation }
        return replaceInput ? lastExpression : ""
    }

    mutating func press(_ key: String) {
        if key == "AC" || error != nil {
            let log = history
            self = Self()
            history = log
            guard key.first?.isNumber == true || key == "." else { return }
        }
        switch key {
        case "0"..."9", ".":
            lastExpression = ""
            if replaceInput { input = "0" }
            waiting = false
            replaceInput = false
            if key == "." {
                if !input.contains(".") { input += "." }
            } else if input.filter(\.isNumber).count < 16 {
                if input == "0" || input == "-0" { input.removeLast() }
                input += key
            }
        case "⌫":
            guard !replaceInput else { return }
            input.removeLast()
            if input == "-" || input.isEmpty { input = "0" }
        case "±":
            lastExpression = ""
            if waiting { input = "-0"; waiting = false; replaceInput = false }
            else if input.hasPrefix("-") { input.removeFirst() }
            else { input = "-" + input }
        case "%":
            guard !waiting else { return }
            lastExpression = ""
            let base = operation == "+" || operation == "−" ? accumulator ?? 1 : 1
            setResult(value / 100 * base)
        case "+", "−", "×", "÷", "=":
            if let lhs = accumulator, let op = operation, !waiting {
                let rhs = value
                let result: Decimal
                switch op {
                case "+": result = lhs + rhs
                case "−": result = lhs - rhs
                case "×": result = lhs * rhs
                default:
                    guard rhs != 0 else { error = "0では割れません"; return }
                    result = lhs / rhs
                }
                setResult(result)
                guard error == nil else { return }
                lastExpression = "\(Self.format(lhs)) \(op) \(Self.format(rhs)) = \(display)"
                history.append(lastExpression)
                if history.count > 30 { history.removeFirst() }
            }
            operation = key == "=" ? nil : key
            accumulator = operation == nil ? nil : value
            waiting = operation != nil
            replaceInput = true
        default: break
        }
    }

    private mutating func setResult(_ result: Decimal) {
        guard !result.isNaN, abs(result) < 10_000_000_000_000_000 else {
            error = "桁数が多すぎます"
            return
        }
        input = NSDecimalNumber(decimal: result).stringValue
        replaceInput = true
    }
}
