# 🎯 Swift Learning Project

Welcome to your Swift learning journey! This project contains organized examples covering Swift fundamentals.

## 📚 Learning Topics

This project covers the following Swift concepts:

1. **Variables and Constants** - Learn about `var` and `let`, type inference, and annotations
2. **Data Types** - Explore Int, Double, String, Bool, Arrays, Dictionaries, and Tuples
3. **Control Flow** - Master if-else, switch, for, while, and repeat-while
4. **Functions** - Understand parameters, return values, default values, and variadic parameters
5. **Optionals** - Handle nil values safely with optional binding and unwrapping
6. **Classes** - Work with reference types, inheritance, and methods
7. **Structs** - Use value types, computed properties, and mutating methods
8. **Protocols** - Define contracts and protocol-oriented programming

## 🚀 Getting Started

### Prerequisites

- macOS with Swift installed (comes with Xcode)
- Xcode Command Line Tools

To verify Swift is installed:
```bash
swift --version
```

### Running the Project

Build and run all examples:
```bash
swift run
```

Build only:
```bash
swift build
```

Run a specific example by modifying `main.swift` to comment out sections you don't want to run.

## 📖 Project Structure

```
LearnSwift/
├── Package.swift                    # Swift Package Manager configuration
├── Sources/
│   ├── main.swift                   # Main entry point
│   ├── 01_VariablesAndConstants.swift
│   ├── 02_DataTypes.swift
│   ├── 03_ControlFlow.swift
│   ├── 04_Functions.swift
│   ├── 05_Optionals.swift
│   ├── 06_Classes.swift
│   ├── 07_Structs.swift
│   └── 08_Protocols.swift
└── README.md
```

## 💡 Learning Path

**Recommended order:**
1. Start with Variables and Constants
2. Move to Data Types
3. Learn Control Flow
4. Master Functions
5. Understand Optionals (crucial for Swift)
6. Explore Classes and Structs (understand the difference)
7. Study Protocols

## 📝 Key Swift Concepts

### Value Types vs Reference Types
- **Structs** are value types (copied when assigned)
- **Classes** are reference types (shared reference when assigned)

### Optionals
Swift's way of handling the absence of a value safely, preventing null pointer exceptions.

### Type Safety
Swift is a type-safe language that helps you catch errors at compile time.

## 🔧 Customization

Feel free to:
- Add more examples to existing files
- Create new files for additional topics (Enums, Closures, Error Handling, etc.)
- Experiment with the code
- Break things and learn from errors!

## 📚 Additional Resources

- [Swift.org Official Documentation](https://swift.org/documentation/)
- [Swift Programming Language Book](https://docs.swift.org/swift-book/)
- [Swift by Example](https://www.hackingwithswift.com/)

## ✨ Next Steps

After completing these basics, consider exploring:
- Closures and Higher-Order Functions
- Error Handling with try-catch
- Enumerations and Pattern Matching
- Generics
- Memory Management and ARC
- Concurrency with async/await

Happy learning! 🚀
