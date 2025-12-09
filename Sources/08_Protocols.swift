// Protocols in Swift
// Define blueprints of methods, properties, and other requirements

// Basic protocol
protocol Drawable {
    func draw()
}

// Protocol with properties
protocol Identifiable {
    var id: String { get }
    var name: String { get set }
}

// Protocol inheritance
protocol AdvancedDrawable: Drawable {
    func drawWithColor(color: String)
}

// Struct conforming to protocol
struct Circle: Drawable {
    var radius: Double
    
    func draw() {
        print("Drawing a circle with radius \(radius)")
    }
}

// Class conforming to multiple protocols
class User: Identifiable, Drawable {
    var id: String
    var name: String
    
    init(id: String, name: String) {
        self.id = id
        self.name = name
    }
    
    func draw() {
        print("Drawing user: \(name) (ID: \(id))")
    }
}

// Protocol with default implementation via extension
protocol Greetable {
    var name: String { get }
    func greet()
}

extension Greetable {
    func greet() {
        print("Hello, I'm \(name)!")
    }
}

struct Teacher: Greetable {
    var name: String
    var subject: String
}

struct Protocols {
    static func runExamples() {
        // Using protocols
        let circle = Circle(radius: 5.0)
        circle.draw()
        
        print()
        let user = User(id: "U001", name: "John Doe")
        user.draw()
        print("User ID: \(user.id), Name: \(user.name)")
        
        // Protocol with default implementation
        print()
        let teacher = Teacher(name: "Ms. Smith", subject: "Mathematics")
        teacher.greet()
        
        // Protocol as a type
        print("\nUsing protocol as type:")
        let drawables: [Drawable] = [circle, user]
        for drawable in drawables {
            drawable.draw()
        }
    }
}
