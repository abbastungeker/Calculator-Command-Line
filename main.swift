//
//  main.swift
//  calc
//
//  Created by Jesse Clark on 13/3/17.
//  Copyright © 2017 UTS. All rights reserved.


import Foundation

var args = ProcessInfo.processInfo.arguments
args.removeFirst() // remove the name of the program

// Main function to execute the calculator program
func main(_ args: [String]) {
    // Create an instance of InputChecker to validate the input expression
    var checker = InputChecker(expression: args)
    do {
        // Validate the input expression
        // If there is any error, an Error will be thrown
        let isValid = try checker.isValidExpression()
        
        if (isValid) {
            // If the expression is valid, calculate the result
            var calculate = Calculator(expression: args)
            let result = try calculate.calculateExpression()
            print(result)
            // Exit the program with success status
            exit(0)
        }
    } catch CalcErrors.divisionByZero {
        // Handle division by zero error
        print("Cannot Divide by Zero")
        // Exit the program with error status
        exit(1)
    } catch CalcErrors.invalidExpression {
        // Handle invalid expression error
        print("Invalid expression. Expected input of the form number operation number .. (e.g., 2 + 3)")
        // Exit the program with error status
        exit(1)
    } catch CalcErrors.invalidNumber(let number) {
        // Handle invalid number error
        print("Invalid number input found: \(number)")
        // Exit the program with error status
        exit(1)
    } catch CalcErrors.invalidOperator(let character) {
        // Handle invalid operator error
        print("Invalid operator input found: \(character)")
        // Exit the program with error status
        exit(1)
    } catch {
        // Handle other errors
        print("Error: \(error)")
        // Exit the program with error status
        exit(1)
    }
}

// Call the main function with the provided arguments
main(args)
