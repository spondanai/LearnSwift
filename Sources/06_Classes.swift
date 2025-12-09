// Classes in Swift
// Reference types with inheritance support

// Base class
class Person {
    var name: String
    var age: Int
    
    // Initializer
    init(name: String, age: Int) {
        self.name = name
        self.age = age
    }
    
    // Method
    func introduce() {
        print("Hi, I'm \(name) and I'm \(age) years old.")
    }
    
    // Deinitializer
    deinit {
        print("  [\(name) is being deinitialized]")
    }
}

// Inherited class
class Student: Person {
    var studentID: String
    var grade: String
    
    init(name: String, age: Int, studentID: String, grade: String) {
        self.studentID = studentID
        self.grade = grade
        super.init(name: name, age: age)
    }
    
    // Override method
    override func introduce() {
        print("Hi, I'm \(name), a student with ID \(studentID), and my grade is \(grade).")
    }
    
    // Additional method
    func study(subject: String) {
        print("\(name) is studying \(subject)")
    }
}

struct Classes {
    static func runExamples() {
        // Create instance of Person
        let person = Person(name: "Alice", age: 30)
        person.introduce()
        
        // Create instance of Student
        print()
        let student = Student(name: "Bob", age: 20, studentID: "S12345", grade: "A")
        student.introduce()
        student.study(subject: "Swift Programming")
        
        // Classes are reference types
        print("\nReference type demonstration:")
        let anotherPerson = person
        anotherPerson.name = "Alice Smith"
        print("Original person name: \(person.name)")  // Will be "Alice Smith"
        print("Another person name: \(anotherPerson.name)")
    }
}
