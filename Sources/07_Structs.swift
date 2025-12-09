// Structs in Swift
// Value types with automatic memberwise initializer

struct Point {
    var x: Double
    var y: Double
    
    // Computed property
    var description: String {
        return "Point(\(x), \(y))"
    }
    
    // Method
    func distanceFromOrigin() -> Double {
        return (x * x + y * y).squareRoot()
    }
    
    // Mutating method (can modify struct properties)
    mutating func moveBy(deltaX: Double, deltaY: Double) {
        x += deltaX
        y += deltaY
    }
}

struct Rectangle {
    var width: Double
    var height: Double
    
    // Computed property
    var area: Double {
        return width * height
    }
    
    var perimeter: Double {
        return 2 * (width + height)
    }
    
    // Method
    func isSquare() -> Bool {
        return width == height
    }
}

struct Structs {
    static func runExamples() {
        // Create struct instance
        var point = Point(x: 3.0, y: 4.0)
        print("Point: \(point.description)")
        print("Distance from origin: \(point.distanceFromOrigin())")
        
        // Mutating method
        point.moveBy(deltaX: 1.0, deltaY: 2.0)
        print("After moving: \(point.description)")
        
        // Rectangle example
        print()
        let rectangle = Rectangle(width: 5.0, height: 10.0)
        print("Rectangle - Width: \(rectangle.width), Height: \(rectangle.height)")
        print("Area: \(rectangle.area)")
        print("Perimeter: \(rectangle.perimeter)")
        print("Is square? \(rectangle.isSquare())")
        
        // Structs are value types
        print("\nValue type demonstration:")
        var point1 = Point(x: 1.0, y: 2.0)
        var point2 = point1  // Creates a copy
        point2.x = 10.0
        print("Point1: \(point1.description)")  // Still (1.0, 2.0)
        print("Point2: \(point2.description)")  // Now (10.0, 2.0)
    }
}
