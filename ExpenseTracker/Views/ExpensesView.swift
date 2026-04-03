//
//  ExpensesView.swift
//  ExpenseTracker
//
//  Created by Reshid Huseynov on 03.04.2026.
//

import SwiftUI
import SwiftData

struct ExpensesView: View {
    @Environment(\.modelContext) var context
    
    @State private var isShowingAddSheet: Bool = false
    @State private var searchKey: String = ""
    @State private var expensetoEdit: Expense?
    @State private var sortType: SortType = .oldToNew
    
    @Query(sort: \Expense.date) var expenses: [Expense]
    
    var body: some View {
        NavigationStack{
            VStack{
                List(){
                    ForEach(expenses){expense in
                        ExpenseRow(expense: expense)
                            .onTapGesture {
                                expensetoEdit = expense
                            }
                    }
                    .onDelete { IndexSet in
                        for index in IndexSet{
                            context.delete(expenses[index])
                        }
                    }
                }
            }
            .navigationTitle("Expenses")
            .sheet(isPresented: $isShowingAddSheet) {
                AddExpenseView()
            }
            .sheet(item: $expensetoEdit) { expense in
                EditExpensesView(expense: expense)
            }
            .toolbar{
                if !expenses.isEmpty{
                    ToolbarItem(placement: .topBarTrailing) {
                        Menu{
                            Picker("test", selection: $sortType) {
                                ForEach(SortType.allCases, id: \.self){ type in
                                    Text(type.rawValue)
                                        .tag(type)
                                }
                            }
                        } label: {
                            Image(systemName: "arrow.up.arrow.down")
                        }
                    }
                    ToolbarItem(placement: .topBarTrailing) {
                        Button{
                            isShowingAddSheet = true
                        }label: {
                            Image(systemName: "plus")
                        }
                    }
                }
            }
            .overlay{
                if expenses.isEmpty{
                    ContentUnavailableView {
                        Label("No Expenses", systemImage: "list.bullet.rectangle.portrait")
                    } description: {
                        Text("Start adding expenses to see your list.")
                    } actions: {
                        Button("Add Expense"){ isShowingAddSheet = true }
                        
                    }

                }
            }
            .searchable(text: $searchKey, placement: .navigationBarDrawer(displayMode: .always))
        }
    }
}

#Preview {
    ExpensesView()
}
