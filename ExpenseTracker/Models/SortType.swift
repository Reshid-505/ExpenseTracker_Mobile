//
//  SortType.swift
//  ExpenseTracker
//
//  Created by Reshid Huseynov on 03.04.2026.
//

import Foundation

enum SortType: String, CaseIterable {
    case oldToNew = "Date old to new"
    case newToOld = "Date new to old"
    case valueAscending = "Value Ascending"
    case valueDescending = "Value Descending"
}
