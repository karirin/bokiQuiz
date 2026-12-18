import Foundation

enum QuizCalculatorTests {
    static func run() {
        var n = 0
        func check(_ keys: String, _ expected: String) {
            var c = QuizCalculator()
            for key in keys { c.press(String(key)) }
            precondition(c.display == expected, "\(keys) => \(c.display) != \(expected)")
            n += 1
        }
        check("20000+300000−30000=", "290,000")
        check("200×8%=", "16")
        check("200+8%=", "216")
        check("200−8%=", "184")
        check("5÷0=", "0では割れません")
        check("5÷0=25", "25")
        check("0000.1+0.2=", "0.3")
        check("42.0.7⌫3", "42.03")
        check("5×±3=", "-15")
        check("15÷3=+5=", "10")
        check("10+×3=", "30")
        check("10÷4=7", "7")
        check("2+3×4=", "20")
        check("12345678901234567", "1,234,567,890,123,456")
        check("9999999999999999+1=", "桁数が多すぎます")
        check("1÷3×3=", "1")
        check("5.00", "5.00")
        check("2.5%","0.025")
        var c = QuizCalculator()
        for _ in 0..<35 { for k in "2+2=" { c.press(String(k)) } }
        c.press("AC")
        precondition(c.history.count == 30 && c.history.last == "2 + 2 = 4" && c.display == "0")
        print("Passed",n,"calculator cases and bounded history")
    }
}
