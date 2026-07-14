//
//  InputValidity.swift
//  calc
//

import Foundation


struct InputChecker {
    private var expression: [String] // Array to store the expression
    private let operators = ["+", "-", "x", "/", "%"] // Array containing valid operators
    
    // Initialize InputChecker with an expression
    init(expression: [String]) {
        self.expression = expression
    }
    
    // Check if the expression has an invalid length
    func checkExpression() throws {
        if (self.expression.count % 2 == 0) {
            throw CalcErrors.invalidExpression
        }
    }
    
    // Check if the input characters are valid
    func checkInputCharacters() throws {
        // Initialize count to keep track of character index
        var count = 1
        // Iterate through each character in the expression
        for i in expression {
            // Check for valid characters
            if (count % 2 == 0 && !self.operators.contains(i)) {
                throw CalcErrors.invalidOperator(operator: i)
            } else if (count % 2 != 0 && Int(i) == nil) {
                // Check for valid numbers
                throw CalcErrors.invalidNumber(number: i)
            }
            count += 1
        }
    }
    
    // Check if the expression is valid
    mutating func isValidExpression() throws -> Bool {
        do {
            // Check the expression and input characters
            try checkExpression()
            try checkInputCharacters()
            return true
        } catch {
            throw error
        }
    }
}
