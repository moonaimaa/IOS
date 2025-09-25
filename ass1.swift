import Foundation

var firstName: String = "Aisha"
var lastName: String  = "Gaziz"
var age: Int          = 0
var birthYear: Int    = 2004
var isStudent: Bool   = true
var height: Double    = 1.62

var city: String      = "Almaty"
var hometown: String  = "Kostanay"
var country: String   = "Kazakhstan"
var university: String? = "KBTU"
var major: String?      = "IT Management"

let currentYear: Int = 2025
age = currentYear - birthYear

var hobby: String = "Dance 💃"
var numberOfHobbies: Int = 5
var favoriteNumber: Int = 7
var isHobbyCreative: Bool = true

var hobbies: [String] = ["Dance 💃", "Coding", "Reading", "Pilates", "Walking 10k steps"]
var favoriteColor: String = "Зелёный 💚"
var favoriteEmoji: String = "🌟"
var likesToTravel: Bool = true
var languages: [String] = ["Kazakh", "Russian", "English", "Turkish"]

let 🧩: String = "Problem-solving"
let 🎵: String = "Lo-fi music while studying"
let 💻: String = "iOS & product management"
let 🧠ReadsPerDay: Int = 12
let 🚶StepsTarget: Int = 10000

var futureGoals: String = """
In the near future, I want to become a top product manager and analyst, create a helpful AI assistant for small businesses, and complete a master’s degree in Europe. I will maintain a healthy lifestyle with Pilates and \(🚶StepsTarget) steps per day while reading \(🧠ReadsPerDay) pages daily. \(favoriteEmoji)
"""

let 🎯: String = "Ship 1 useful product every quarter"
let 📚: String = "Finish 12 impactful books/year"

var lifeStory: String = """
My name is \(firstName) \(lastName). I am \(age) years old, born in \(birthYear). Currently, I am \(isStudent ? "" : "not ")a student\(university != nil ? " at \(university!)" : ""), majoring in \(major ?? "General Studies"). My height is \(height)m. I live in \(city), \(country), but my hometown is \(hometown).

My favorite hobby is \(hobby) — this is \(isHobbyCreative ? "a creative" : "not a creative") hobby. I have \(numberOfHobbies) hobbies in total: \(hobbies.joined(separator: ", ")). My favorite number is \(favoriteNumber). My favorite color is \(favoriteColor). I speak \(languages.count) languages: \(languages.joined(separator: ", ")). Traveling: \(likesToTravel ? "love it" : "not really my thing").

Some fun extras I enjoy: \(🧩), \(🎵), and \(💻).

Future goals: \(futureGoals)
Main yearly goals include: \(🎯) and \(📚).
"""

print(lifeStory)
