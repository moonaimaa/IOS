import Foundation

// -----------------------------
// Problem 1: FizzBuzz
// -----------------------------
for i in 1...100 {
    if i % 3 == 0 && i % 5 == 0 {
        print("FizzBuzz")
    } else if i % 3 == 0 {
        print("Fizz")
    } else if i % 5 == 0 {
        print("Buzz")
    } else {
        print(i)
    }
}

// -----------------------------
// Problem 2: Prime Numbers
// -----------------------------
func isPrime(_ number: Int) -> Bool {
    if number < 2 { return false }
    for i in 2..<number {
        if number % i == 0 {
            return false
        }
    }
    return true
}

for i in 1...100 {
    if isPrime(i) {
        print(i, terminator: " ")
    }
}
print("\n")

// -----------------------------
// Problem 3: Temperature Converter
// -----------------------------
func celsiusToFahrenheit(_ c: Double) -> Double { return (c * 9/5) + 32 }
func celsiusToKelvin(_ c: Double) -> Double { return c + 273.15 }
func fahrenheitToCelsius(_ f: Double) -> Double { return (f - 32) * 5/9 }
func fahrenheitToKelvin(_ f: Double) -> Double { return (f - 32) * 5/9 + 273.15 }
func kelvinToCelsius(_ k: Double) -> Double { return k - 273.15 }
func kelvinToFahrenheit(_ k: Double) -> Double { return (k - 273.15) * 9/5 + 32 }

// Пример: вместо input — зададим вручную
let value = 25.0
let unit = "C"

if unit == "C" {
    print("\(value)°C = \(celsiusToFahrenheit(value))°F, \(celsiusToKelvin(value))K")
} else if unit == "F" {
    print("\(value)°F = \(fahrenheitToCelsius(value))°C, \(fahrenheitToKelvin(value))K")
} else if unit == "K" {
    print("\(value)K = \(kelvinToCelsius(value))°C, \(kelvinToFahrenheit(value))°F")
}

// -----------------------------
// Problem 4: Shopping List Manager
// -----------------------------
var shoppingList: [String] = []

func addItem(_ item: String) {
    shoppingList.append(item)
}

func removeItem(_ item: String) {
    if let index = shoppingList.firstIndex(of: item) {
        shoppingList.remove(at: index)
    }
}

func showList() {
    print("Shopping List: \(shoppingList)")
}

addItem("Apples")
addItem("Milk")
showList()
removeItem("Milk")
showList()

// -----------------------------
// Problem 5: Word Frequency Counter
// -----------------------------
let sentence = "Hello hello, world! World world"
let words = sentence.lowercased().components(separatedBy: CharacterSet.alphanumerics.inverted)
var freq: [String: Int] = [:]

for word in words where !word.isEmpty {
    freq[word, default: 0] += 1
}

print(freq)

// -----------------------------
// Problem 6: Fibonacci Sequence
// -----------------------------
func fibonacci(_ n: Int) -> [Int] {
    if n <= 0 { return [] }
    if n == 1 { return [0] }
    var seq = [0, 1]
    while seq.count < n {
        let next = seq[seq.count-1] + seq[seq.count-2]
        seq.append(next)
    }
    return seq
}

print(fibonacci(10))

// -----------------------------
// Problem 7: Grade Calculator
// -----------------------------
let students = ["Alice": 80, "Bob": 95, "Charlie": 60]
let scores = Array(students.values)
let average = Double(scores.reduce(0, +)) / Double(scores.count)
let maxScore = scores.max() ?? 0
let minScore = scores.min() ?? 0

print("Average: \(average), Max: \(maxScore), Min: \(minScore)")
for (name, score) in students {
    print("\(name): \(score) (\(score >= Int(average) ? "Above" : "Below") average)")
}

// -----------------------------
// Problem 8: Palindrome Checker
// -----------------------------
func isPalindrome(_ text: String) -> Bool {
    let filtered = text.lowercased().filter { $0.isLetter }
    return filtered == String(filtered.reversed())
}

print(isPalindrome("A man a plan a canal Panama"))

// -----------------------------
// Problem 9: Simple Calculator
// -----------------------------
func add(_ a: Double, _ b: Double) -> Double { return a + b }
func sub(_ a: Double, _ b: Double) -> Double { return a - b }
func mul(_ a: Double, _ b: Double) -> Double { return a * b }
func div(_ a: Double, _ b: Double) -> Double {
    return b == 0 ? Double.nan : a / b
}

let a = 10.0, b = 5.0
print("Add: \(add(a,b)), Sub: \(sub(a,b)), Mul: \(mul(a,b)), Div: \(div(a,b))")

// -----------------------------
// Problem 10: Unique Characters
// -----------------------------
func hasUniqueCharacters(_ text: String) -> Bool {
    var seen: Set<Character> = []
    for char in text {
        if seen.contains(char) {
            return false
        }
        seen.insert(char)
    }
    return true
}

print(hasUniqueCharacters("Swift"))
print(hasUniqueCharacters("Hello"))
