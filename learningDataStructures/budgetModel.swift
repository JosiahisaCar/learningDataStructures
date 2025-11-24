//
//  budgetModel.swift
//  learningDataStructures
//
//  Created by Josiah Carver on 11/24/25.
//

import Foundation
import SwiftData
import SwiftUI


// model tells swift i want to save the data forever
@Model

//in the class section you define the variable and then tell the structure what kind of data you want to store, for example amount you want to store in a double for decimal point precision
class Transaction {
    var amount: Double
    var category: String
    var storeName:String?
    var date: Date
    var note: String?
    var isExpense = Bool()
    
    //init is a function that makes a new transaction kinda like filling out a form
    init(amount: Double, category: String, date: Date, note: String = "", isExpense: Bool = true){
        self.amount = amount
        self.category = category
        self.date = date
        self.note = note
        self.isExpense = isExpense
    }
}
