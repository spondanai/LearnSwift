// Functions in Swift
// Demonstrates function definition, parameters, return values, and more

struct Functions {
    static func runExamples() {
        // Simple function
        simpleGreeting()
        
        // Function with parameters
        greet(name: "Alice")
        
        // Function with return value
        let sum = add(a: 5, b: 3)
        print("5 + 3 = \(sum)")
        
        // Function with multiple return values (tuple)
        let stats = calculateStats(numbers: [1, 2, 3, 4, 5])
        print("\nStats - Min: \(stats.min), Max: \(stats.max), Sum: \(stats.sum)")
        
        // Function with default parameter
        greetWithTime(name: "Bob")
        greetWithTime(name: "Charlie", timeOfDay: "evening")
        
        // Function with variadic parameters
        let average = calculateAverage(numbers: 10, 20, 30, 40, 50)
        print("\nAverage: \(average)")
    }
    
    // Simple function without parameters or return value
    static func simpleGreeting() {
        print("Hello from a simple function!")
    }
    
    // Function with parameter
    static func greet(name: String) {
        print("\nHello, \(name)!")
    }
    
    // Function with return value
    static func add(a: Int, b: Int) -> Int {
        return a + b
    }
    
    // Function returning multiple values using tuple
    static func calculateStats(numbers: [Int]) -> (min: Int, max: Int, sum: Int) {
        let min = numbers.min() ?? 0
        let max = numbers.max() ?? 0
        let sum = numbers.reduce(0, +)
        return (min, max, sum)
    }
    
    // Function with default parameter value
    static func greetWithTime(name: String, timeOfDay: String = "morning") {
        print("\nGood \(timeOfDay), \(name)!")
    }
    
    // Function with variadic parameters
    static func calculateAverage(numbers: Double...) -> Double {
        guard !numbers.isEmpty else { return 0 }
        let sum = numbers.reduce(0, +)
        return sum / Double(numbers.count)
    }
}
