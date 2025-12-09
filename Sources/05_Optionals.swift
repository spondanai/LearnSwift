// Optionals in Swift
// Handles the absence of a value safely

struct Optionals {
    static func runExamples() {
        // Optional declaration
        var optionalName: String? = "John"
        var optionalAge: Int? = nil
        
        print("Optional name: \(String(describing: optionalName))")
        print("Optional age: \(String(describing: optionalAge))")
        
        // Optional binding with if-let
        if let name = optionalName {
            print("\nUnwrapped name: \(name)")
        } else {
            print("\nNo name available")
        }
        
        // Nil coalescing operator
        let displayAge = optionalAge ?? 0
        print("\nAge (with default): \(displayAge)")
        
        // Optional chaining
        let nameLength = optionalName?.count
        print("Name length: \(String(describing: nameLength))")
        
        // Guard statement
        checkAge(age: 25)
        checkAge(age: nil)
        
        // Force unwrapping (use with caution!)
        optionalName = "Alice"
        if optionalName != nil {
            print("\nForce unwrapped name: \(optionalName!)")
        }
        
        // Implicitly unwrapped optional
        var implicitString: String! = "Hello"
        print("\nImplicitly unwrapped: \(implicitString!)")
    }
    
    static func checkAge(age: Int?) {
        guard let validAge = age else {
            print("\nNo age provided")
            return
        }
        print("\nValid age: \(validAge)")
    }
}
