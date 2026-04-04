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
    @EnvironmentObject var vm: ExpensesViewModel
    
    @State private var isShowingAddSheet: Bool = false
    @State private var sortType: SortType = .dateOldToNew
    @State private var searchText: String = ""
    
    @Query(sort: \Expense.date) var expenses: [Expense]
    
    var body: some View {
        NavigationStack{
            ExpensesListingView(sort: sortType.sortDescriptor(), searchString: searchText)
                .navigationTitle("Expenses")
                .sheet(isPresented: $isShowingAddSheet) {
                    AddExpenseView()
                }
                .sheet(item: $vm.expensetoEdit) { expense in
                    EditExpensesView(expense: expense)
                }
                .toolbar{
                    if !expenses.isEmpty{
                        ToolbarItem(placement: .topBarTrailing) {
                            Menu{
                                Picker("Sort", selection: $sortType) {
                                    ForEach(SortType.allCases, id: \.self){ type in
                                        Text(type.title)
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
                .searchable(text: $searchText, placement: .navigationBarDrawer(displayMode: .always))
        }
    }
}

#Preview {
    ExpensesView()
        .environmentObject(ExpensesViewModel())
}
