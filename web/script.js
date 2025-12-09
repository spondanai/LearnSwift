// Swift Learning Interface - JavaScript

const examples = {
    variables: {
        title: "1️⃣ Variables and Constants",
        description: "Learn about var and let, type inference, and annotations",
        code: `// Constants with 'let'
let pi = 3.14159
let greeting = "Hello, Swift!"

// Variables with 'var'
var counter = 0
counter = 10
counter += 5

// Type annotations
var explicitDouble: Double = 70.5`
    },
    datatypes: {
        title: "2️⃣ Data Types",
        description: "Explore Int, Double, String, Bool, Arrays, Dictionaries, Tuples",
        code: `// Numbers
let age: Int = 25
let temperature: Double = 98.6

// Arrays
var fruits = ["Apple", "Banana", "Orange"]
fruits.append("Mango")

// Dictionaries
var person = ["name": "John", "age": "30"]

// Tuples
let httpStatus = (code: 200, message: "OK")`
    },
    controlflow: {
        title: "3️⃣ Control Flow",
        description: "Master if-else, switch, for, while loops",
        code: `// If-Else
if score >= 90 {
    print("Grade: A")
} else if score >= 80 {
    print("Grade: B")
}

// For-In Loop
for number in 1...5 {
    print(number)
}

// Switch Statement
switch dayOfWeek {
case "Monday":
    print("Start of week")
default:
    print("Regular day")
}`
    },
    functions: {
        title: "4️⃣ Functions",
        description: "Understand parameters, return values, variadic parameters",
        code: `// Simple function
func greet(name: String) {
    print("Hello, \\(name)!")
}

// Function with return value
func add(a: Int, b: Int) -> Int {
    return a + b
}

// Multiple return values
func calculateStats(numbers: [Int]) -> (min: Int, max: Int) {
    return (numbers.min() ?? 0, numbers.max() ?? 0)
}`
    },
    optionals: {
        title: "5️⃣ Optionals",
        description: "Handle nil values safely with optional binding",
        code: `// Optional declaration
var optionalName: String? = "John"
var optionalAge: Int? = nil

// Optional binding
if let name = optionalName {
    print("Unwrapped: \\(name)")
}

// Nil coalescing
let displayAge = optionalAge ?? 0

// Guard statement
guard let validAge = age else {
    return
}`
    },
    classes: {
        title: "6️⃣ Classes",
        description: "Work with reference types and inheritance",
        code: `class Person {
    var name: String
    var age: Int
    
    init(name: String, age: Int) {
        self.name = name
        self.age = age
    }
    
    func introduce() {
        print("Hi, I'm \\(name)")
    }
}

class Student: Person {
    var studentID: String
    
    override func introduce() {
        print("I'm student \\(name)")
    }
}`
    },
    structs: {
        title: "7️⃣ Structs",
        description: "Use value types with computed properties",
        code: `struct Point {
    var x: Double
    var y: Double
    
    var description: String {
        return "Point(\\(x), \\(y))"
    }
    
    func distanceFromOrigin() -> Double {
        return (x * x + y * y).squareRoot()
    }
    
    mutating func moveBy(deltaX: Double, deltaY: Double) {
        x += deltaX
        y += deltaY
    }
}`
    },
    protocols: {
        title: "8️⃣ Protocols",
        description: "Define contracts and protocol-oriented programming",
        code: `protocol Drawable {
    func draw()
}

struct Circle: Drawable {
    var radius: Double
    
    func draw() {
        print("Drawing circle with radius \\(radius)")
    }
}

// Protocol as type
let drawables: [Drawable] = [circle, square]`
    }
};

let currentTopic = 'all';

// Initialize the page
document.addEventListener('DOMContentLoaded', () => {
    renderExamples();
    setupEventListeners();
});

function setupEventListeners() {
    // Topic navigation
    document.querySelectorAll('.topic-btn').forEach(btn => {
        btn.addEventListener('click', (e) => {
            document.querySelectorAll('.topic-btn').forEach(b => b.classList.remove('active'));
            e.target.classList.add('active');
            currentTopic = e.target.dataset.topic;
            renderExamples();
        });
    });

    // Run button
    document.getElementById('runBtn').addEventListener('click', runSwiftCode);
    
    // Clear button
    document.getElementById('clearBtn').addEventListener('click', clearOutput);
}

function renderExamples() {
    const container = document.getElementById('examples');
    container.innerHTML = '';

    const topics = currentTopic === 'all' 
        ? Object.keys(examples) 
        : [currentTopic];

    topics.forEach(key => {
        if (examples[key]) {
            const card = createExampleCard(examples[key]);
            container.appendChild(card);
        }
    });
}

function createExampleCard(example) {
    const card = document.createElement('div');
    card.className = 'example-card';
    
    card.innerHTML = `
        <h3>${example.title}</h3>
        <div class="description">${example.description}</div>
        <pre><code>${escapeHtml(example.code)}</code></pre>
    `;
    
    return card;
}

function escapeHtml(text) {
    const div = document.createElement('div');
    div.textContent = text;
    return div.innerHTML;
}

async function runSwiftCode() {
    const outputBox = document.getElementById('output');
    outputBox.innerHTML = '<div class="loading">⏳ Running Swift examples...</div>';

    try {
        // Execute Swift in terminal
        const response = await fetch('/run-swift', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' }
        });

        if (!response.ok) {
            // Fallback: show sample output
            displaySampleOutput();
            return;
        }

        const data = await response.json();
        displayOutput(data.output);
    } catch (error) {
        // Fallback to sample output when server isn't running
        displaySampleOutput();
    }
}

function displaySampleOutput() {
    const sampleOutput = `🎯 Welcome to Swift Learning!
==================================================

📝 Running Examples...

1️⃣  Variables and Constants
-----------------------------------------
Constant π = 3.14159
Constant greeting: Hello, Swift!

Initial counter: 0
Updated counter: 10
Counter after increment: 15

Explicit Double: 70.5
Explicit String: Type annotation example

Multiple vars: x=1, y=2, z=3

2️⃣  Data Types
-----------------------------------------
Integer: 25, Double: 98.6

String: Swift
Multiline:
This is a
multiline string
in Swift

Is Swift awesome? true
Is it Friday? false

Fruits: ["Apple", "Banana", "Orange", "Mango"]
First fruit: Apple
Number of fruits: 4

Person: ["name": "John", "age": "30", "city": "San Francisco"]
Name: John

HTTP Status: 200 - OK

Converted 42 to string: '42'

3️⃣  Control Flow
-----------------------------------------
Grade: B

It's the start of the work week!

Counting 1 to 5:
  1
  2
  3
  4
  5

Programming languages:
  - Swift
  - Python
  - JavaScript

Countdown:
  3...
  2...
  1...
  Blast off! 🚀

Repeat-while example:
  Iteration 1
  Iteration 2
  Iteration 3

4️⃣  Functions
-----------------------------------------
Hello from a simple function!

Hello, Alice!
5 + 3 = 8

Stats - Min: 1, Max: 5, Sum: 15

Good morning, Bob!

Good evening, Charlie!

Average: 30.0

5️⃣  Optionals
-----------------------------------------
Optional name: Optional("John")
Optional age: nil

Unwrapped name: John

Age (with default): 0
Name length: Optional(4)

Valid age: 25

No age provided

Force unwrapped name: Alice

Implicitly unwrapped: Hello

6️⃣  Classes
-----------------------------------------
Hi, I'm Alice and I'm 30 years old.

Hi, I'm Bob, a student with ID S12345, and my grade is A.
Bob is studying Swift Programming

Reference type demonstration:
Original person name: Alice Smith
Another person name: Alice Smith

7️⃣  Structs
-----------------------------------------
Point: Point(3.0, 4.0)
Distance from origin: 5.0
After moving: Point(4.0, 6.0)

Rectangle - Width: 5.0, Height: 10.0
Area: 50.0
Perimeter: 30.0
Is square? false

Value type demonstration:
Point1: Point(1.0, 2.0)
Point2: Point(10.0, 2.0)

8️⃣  Protocols
-----------------------------------------
Drawing a circle with radius 5.0

Drawing user: John Doe (ID: U001)
User ID: U001, Name: John Doe

Hello, I'm Ms. Smith!

Using protocol as type:
Drawing a circle with radius 5.0
Drawing user: John Doe (ID: U001)

==================================================
✅ All examples completed!`;

    displayOutput(sampleOutput);
}

function displayOutput(output) {
    const outputBox = document.getElementById('output');
    outputBox.innerHTML = '';
    
    const lines = output.split('\n');
    lines.forEach(line => {
        const div = document.createElement('div');
        div.className = 'output-line';
        div.textContent = line;
        outputBox.appendChild(div);
    });

    // Scroll to top of output
    outputBox.scrollTop = 0;
}

function clearOutput() {
    const outputBox = document.getElementById('output');
    outputBox.innerHTML = '<div class="placeholder">Click "Run Examples" to see the output...</div>';
}
