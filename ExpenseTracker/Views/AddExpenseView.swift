//
//  AddExpenseView.swift
//  ExpenseTracker
//
//  Created by Reshid Huseynov on 03.04.2026.
//

import SwiftUI
import SwiftData

struct AddExpenseView: View {
    @Environment(\.dismiss) var dismiss
    @Environment(\.modelContext) var context
    @EnvironmentObject var vm: ExpensesViewModel
    
    @State private var name: String = ""
    @State private var date: Date = .now
    @State private var value: Double = 0
    
    var body: some View {
        NavigationStack{
            Form{
                TextField("Expense Name", text: $name)
                DatePicker("Expense Date", selection: $date, displayedComponents: .date)
                TextField("Expense Value", value: $value, format: .currency(code: "USD"))
                    .keyboardType(.decimalPad)
            }
            .navigationTitle("Add Expense")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar{
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel"){ dismiss() }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Save"){
                        vm.addExpense(name: name, date: date, value: value, context: context)
                        dismiss()
                    }
                }
            }
        }
    }
}

#Preview {
//    AddExpenseView()
}
