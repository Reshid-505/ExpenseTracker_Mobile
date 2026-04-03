//
//  ExpenseTrackerApp.swift
//  ExpenseTracker
//
//  Created by Reshid Huseynov on 03.04.2026.
//

import SwiftUI
import SwiftData

@main
struct ExpenseTrackerApp: App {
//    @StateObject var vm: ExpensesViewModel = ExpensesViewModel()
    var body: some Scene {
        WindowGroup {
            ContentView()
//                .environmentObject(vm)
        }
        .modelContainer(for: Expense.self)
    }
}
