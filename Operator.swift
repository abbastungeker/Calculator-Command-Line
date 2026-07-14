//
//  Operator.swift
//  calc
//


import Foundation

struct Operator {
    
    // Function to add two numbers
    func add(num1: Int, num2: Int) -> Int {
        return num1 + num2
    }
    
    // Function to subtract two numbers
    func subtract(num1: Int, num2: Int) -> Int {
        return num1 - num2
    }
    
    // Function to multiply two numbers
    func multiply(num1: Int, num2: Int) -> Int {
        return num1 * num2
    }
    
    // Function to divide two numbers, throws an error if division by zero is attempted
    func divide(num1: Int, num2: Int) throws -> Int {
        if (num2 == 0) {
            throw CalcErrors.divisionByZero
        }
        return num1 / num2
    }
    
    // Function to calculate the modulus of two numbers, throws an error if division by zero is attempted
    mutating func modulus(num1: Int, num2: Int) throws -> Int {
        if (num2 == 0) {
            throw CalcErrors.divisionByZero
        }
        return num1 % num2
    }
}

