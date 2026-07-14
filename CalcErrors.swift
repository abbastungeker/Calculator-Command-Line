//
//  CalcErrors.swift
//  calc
//

import Foundation

// Enumeration defining possible errors that can occur during calculations
enum CalcErrors: Error {
    // Error case for division by zero
    case divisionByZero
    // Error case for encountering an invalid operator
    case invalidOperator(operator: String)
    // Error case for encountering an invalid number
    case invalidNumber(number: String)
    // Error case for an invalid expression length
    case invalidExpression
}


