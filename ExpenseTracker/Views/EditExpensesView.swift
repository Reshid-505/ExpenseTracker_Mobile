//
//  EditExpensesView.swift
//  ExpenseTracker
//
//  Created by Reshid Huseynov on 03.04.2026.
//

import SwiftUI
import SwiftData

struct EditExpensesView: View {
    @Environment(\.dismiss) var dismiss
    @Environment(\.modelContext) var context
    
    @Bindable var expense: Expense
    
    var body: some View {
        NavigationStack{
            Form{
                TextField("Expense Name", text: $expense.name)
                DatePicker("Expense Date", selection: $expense.date, displayedComponents: .date)
                TextField("Expense Value", value: $expense.value, format: .currency(code: "USD"))
                    .keyboardType(.decimalPad)
            }
            .navigationTitle("Edit Expense")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar{
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done"){ dismiss() }
                }
            }
        }
    }
}

#Preview {
//    EditExpensesView()
}
