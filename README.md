# Calculator Command Line

This is an individual university project I completed during my studies at the University of Technology Sydney.

It is a Swift command-line calculator that evaluates arithmetic expressions with operator precedence, input validation, and error handling.

## Features

- Addition, subtraction, multiplication, division, and modulus
- Operator precedence
- Positive and negative numbers
- Validation of numbers and operators
- Error handling for invalid expressions
- Division-by-zero protection

## Technologies

- Swift
- Command-line interface

## Running the Project

Compile the Swift source files:

```bash
swiftc *.swift -o calculator
```

Run the calculator followed by an arithmetic expression:

```bash
./calculator 2 + 4 x 3
```

Example output:

```text
14
```

## Project Structure

- `main.swift` — application entry point
- `Calculator.swift` — expression calculation logic
- `Operator.swift` — supported arithmetic operators
- `InputChecker.swift` — command-line input validation
- `CalcErrors.swift` — custom calculator errors
