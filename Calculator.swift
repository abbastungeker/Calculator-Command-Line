//
//  Calculator.swift
//  calc
//

import Foundation

// Define a struct for the calculator
struct Calculator {
    private var expression: [String] // Array to store the expression
    private var operate = Operator() // Instance of Operator struct for performing operations

    // Constructor to initialize the calculator with an expression
    init(expression: [String]) {
        self.expression = expression
    }
    
    // Check if a character is a priority operator (multiplication, division, or modulus)
    func isPriorityOperator(character: String) -> Bool {
        if ("x" == character || "/" == character || "%" == character) {
            return true
        } else {
            return false
        }
    }
    
    // Handle the operation at a specific index in the expression array
    mutating func handleOperation(list: [String], index: Int, iterationLength: Int) throws -> ([String], Int, Int) {
        do {
            var tempArray = list
            var tempLength = iterationLength
            var i = index

            var result = 0
            let num1 = Int(tempArray[index - 1])!
            let num2 = Int(tempArray[index + 1])!
            if ("x" == tempArray[i]) {
                result = self.operate.multiply(num1: num1, num2: num2)
            } else if ("/" == tempArray[i]) {
                result = try self.operate.divide(num1: num1, num2: num2)
            } else if ("%" == tempArray[i]) {
                result = try self.operate.modulus(num1: num1, num2: num2)
            } else if ("+" == tempArray[i]) {
                result = self.operate.add(num1: num1, num2: num2)
            } else if ("-" == tempArray[i]) {
                result = self.operate.subtract(num1: num1, num2: num2)
            }
            // Assign the evaluated result to the first number
            tempArray[index - 1] = String(result)
            // Remove the operator
            tempArray.remove(at: index)
            // Check array length
            if (index < tempLength) {
                // Remove the second number
                tempArray.remove(at: index)
            }
            // Update iteration length and index after array manipulation
            tempLength = tempLength - 2
            i = i - 1

            return(tempArray, tempLength, i)
        } catch {
            throw error
        }
    }

    // Evaluate the expression
    mutating func evaluateExpression() throws -> Int {
        // Copy the input to an array for manipulation and assignments
        var array = self.expression
        var length = array.count
        var i = 0

        // Iterate and evaluate priority operators (x, /, and %)
        while i < length {
            // Check only when the index corresponds to an operator
            if (i % 2 != 0) {
                if (isPriorityOperator(character: array[i])) {
                    (array, length, i) = try handleOperation(list: array, index: i, iterationLength: length)
                }
            }
            i += 1
        }

        // Iterate and evaluate the rest of the operators (+ and -)
        var y = 0
        // Check only when the index corresponds to an operator
        while y < length {
            if (y % 2 != 0) {
                (array, length, y) = try handleOperation(list: array, index: y, iterationLength: length)
            }
            y += 1
        }
        return Int(array[0])!
    }

    // Calculate the expression
    mutating func calculateExpression() throws -> Int {
        do {
            let result = try evaluateExpression()
            return result
        } catch {
            throw error
        }
    }
}
