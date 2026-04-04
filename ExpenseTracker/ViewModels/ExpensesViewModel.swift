//
//  ExpensesViewModel.swift
//  ExpenseTracker
//
//  Created by Reshid Huseynov on 03.04.2026.
//
import SwiftUI
internal import Combine
import SwiftData

final class ExpensesViewModel: ObservableObject{
    
    @Published var expensetoEdit: Expense?
    
    func addExpense(name: String, date: Date, value: Double, context: ModelContext) {
        let newExpense = Expense(name: name, date: date, value: value)
        context.insert(newExpense)
    }
    
    func deleteExpense(IndexSet: IndexSet, expenses: [Expense], context: ModelContext) {
        for index in IndexSet{
            context.delete(expenses[index])            
        }
    }
}
