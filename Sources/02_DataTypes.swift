// Common Data Types in Swift
// Int, Double, String, Bool, Arrays, Dictionaries, Tuples

struct DataTypes {
    static func runExamples() {
        // Numbers
        let age: Int = 25
        let temperature: Double = 98.6
        print("Integer: \(age), Double: \(temperature)")
        
        // Strings
        let name = "Swift"
        let multilineString = """
        This is a
        multiline string
        in Swift
        """
        print("\nString: \(name)")
        print("Multiline:\n\(multilineString)")
        
        // Booleans
        let isSwiftAwesome = true
        let isFriday = false
        print("\nIs Swift awesome? \(isSwiftAwesome)")
        print("Is it Friday? \(isFriday)")
        
        // Arrays
        var fruits = ["Apple", "Banana", "Orange"]
        fruits.append("Mango")
        print("\nFruits: \(fruits)")
        print("First fruit: \(fruits[0])")
        print("Number of fruits: \(fruits.count)")
        
        // Dictionaries
        var person = [
            "name": "John",
            "age": "30",
            "city": "San Francisco"
        ]
        print("\nPerson: \(person)")
        print("Name: \(person["name"] ?? "Unknown")")
        
        // Tuples
        let httpStatus = (code: 200, message: "OK")
        print("\nHTTP Status: \(httpStatus.code) - \(httpStatus.message)")
        
        // Type conversion
        let intValue = 42
        let stringValue = String(intValue)
        print("\nConverted \(intValue) to string: '\(stringValue)'")
    }
}
