//
//  Expense.swift
//  ExpenseTracker
//
//  Created by Reshid Huseynov on 03.04.2026.
//

import SwiftUI
import SwiftData

@Model
class Expense{
    var name: String
    var date: Date
    var value: Double
    
    init(name: String, date: Date, value: Double) {
        self.name = name
        self.date = date
        self.value = value
    }
}
