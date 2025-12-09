// Control Flow: if, switch, for, while
// Demonstrates conditional statements and loops

struct ControlFlow {
    static func runExamples() {
        // If-Else Statements
        let score = 85
        
        if score >= 90 {
            print("Grade: A")
        } else if score >= 80 {
            print("Grade: B")
        } else if score >= 70 {
            print("Grade: C")
        } else {
            print("Grade: F")
        }
        
        // Switch Statement
        let dayOfWeek = "Monday"
        
        switch dayOfWeek {
        case "Monday":
            print("\nIt's the start of the work week!")
        case "Friday":
            print("\nAlmost weekend!")
        case "Saturday", "Sunday":
            print("\nIt's the weekend!")
        default:
            print("\nIt's a regular weekday")
        }
        
        // For-In Loop
        print("\nCounting 1 to 5:")
        for number in 1...5 {
            print("  \(number)")
        }
        
        // Loop with array
        let languages = ["Swift", "Python", "JavaScript"]
        print("\nProgramming languages:")
        for language in languages {
            print("  - \(language)")
        }
        
        // While Loop
        var countdown = 3
        print("\nCountdown:")
        while countdown > 0 {
            print("  \(countdown)...")
            countdown -= 1
        }
        print("  Blast off! 🚀")
        
        // Repeat-While Loop
        var repeatCounter = 1
        print("\nRepeat-while example:")
        repeat {
            print("  Iteration \(repeatCounter)")
            repeatCounter += 1
        } while repeatCounter <= 3
    }
}
