//
//  ExpensesListingView.swift
//  ExpenseTracker
//
//  Created by Reshid Huseynov on 04.04.2026.
//

import SwiftUI
import SwiftData

struct ExpensesListingView: View {
    @Environment(\.modelContext) var context
    @EnvironmentObject var vm: ExpensesViewModel
    
    @Query(sort: [SortDescriptor(\Expense.date), SortDescriptor(\Expense.date, order: .reverse),SortDescriptor(\Expense.value), SortDescriptor(\Expense.value, order: .reverse)]) var expenses: [Expense]
    
    var body: some View {
        List(){
            ForEach(expenses){expense in
                ExpenseRow(expense: expense)
                    .onTapGesture {
                        vm.expensetoEdit = expense
                    }
            }
            .onDelete{ vm.deleteExpense(IndexSet: $0, expenses: expenses, context: context) }
        }
    }
    
    init(sort: SortDescriptor<Expense>, searchString: String){
        _expenses = Query(filter: #Predicate {
            if searchString.isEmpty {
                return true
            }else{
                return $0.name.localizedStandardContains(searchString)
            }
        },sort: [sort])
    }

}

#Preview {
//    ExpensesListingView()
}
