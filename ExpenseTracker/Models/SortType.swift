//
//  SortType.swift
//  ExpenseTracker
//
//  Created by Reshid Huseynov on 03.04.2026.
//

import Foundation

enum SortType: CaseIterable {
    case dateOldToNew
    case dateNewToOld
    case valueLowToHigh
    case valueHighToLow
}

extension SortType{
    var title: String {
        switch self {
        case .dateOldToNew:
            return "Oldest First"
        case .dateNewToOld:
            return "Newest First"
        case .valueLowToHigh:
            return "Amount: Low to High"
        case .valueHighToLow:
            return "Amount: High to Low"
        }
    }
}
extension SortType{
    func sortDescriptor() -> SortDescriptor<Expense>{
        switch self{
        case .dateOldToNew:
            return SortDescriptor(\Expense.date)
        case .dateNewToOld:
            return SortDescriptor(\Expense.date, order: .reverse)
        case .valueLowToHigh:
            return SortDescriptor(\Expense.value)
        case .valueHighToLow:
            return SortDescriptor(\Expense.value, order: .reverse)
        }
    }
}
