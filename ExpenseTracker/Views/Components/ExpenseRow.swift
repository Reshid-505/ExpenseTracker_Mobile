//
//  ExpenseRow.swift
//  ExpenseTracker
//
//  Created by Reshid Huseynov on 03.04.2026.
//

import SwiftUI

struct ExpenseRow: View {
    var expense: Expense
    var body: some View {
        HStack {
            Text(expense.date, format: .dateTime.year().month(.abbreviated).day())
                .frame(width: 120, alignment: .leading)
            Text(expense.name)
            Spacer()
            Text(expense.value, format: .currency(code: "USD"))
        }
    }
}

#Preview {
    ExpenseRow(expense: Expense(name: "Groceries", date: Date(), value: 100))
}
