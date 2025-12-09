// Variables and Constants in Swift
// Variables (var) can be changed, Constants (let) cannot

struct VariablesAndConstants {
    static func runExamples() {
        // Constants with 'let' - value cannot be changed
        let pi = 3.14159
        let greeting = "Hello, Swift!"
        
        print("Constant π = \(pi)")
        print("Constant greeting: \(greeting)")
        
        // Variables with 'var' - value can be changed
        var counter = 0
        print("\nInitial counter: \(counter)")
        
        counter = 10
        print("Updated counter: \(counter)")
        
        counter += 5
        print("Counter after increment: \(counter)")
        
        // Type annotations (optional when type can be inferred)
        var explicitDouble: Double = 70.5
        var explicitString: String = "Type annotation example"
        
        print("\nExplicit Double: \(explicitDouble)")
        print("Explicit String: \(explicitString)")
        
        // Multiple variables on one line
        var x = 1, y = 2, z = 3
        print("\nMultiple vars: x=\(x), y=\(y), z=\(z)")
    }
}
