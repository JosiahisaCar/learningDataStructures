//
//  Transaction view.swift
//  learningDataStructures
//
//  Created by Josiah Carver on 11/24/25.
//

import SwiftUI
import SwiftData

struct addTransactionView: View {
    @Environment(\.modelContext) private var modelContex
    @Environment(\.dismiss) private var dismiss
    
    @State private var amount = ""
    @State private var storeName = ""
    @State private var date: Date = Date()
    @State private var category: String = "🍕 Food"
    @State private var notes: String = ""
    @State private var isExpense = true
    
    let Categories = ["🍕 Food", "🚗 Vehicle", "🍿 Entertainment", "💸 Bills", "🚪 Household", "🐶🐱 Pets", "📚 Education", "🩺 Healthcare", "🪥 Daily Essentials", "🤷‍♂️ Other"]
    
    var body: some View {
        NavigationStack{
            Form {
                Picker("Type", selection: $isExpense){
                    Text("Expense").tag(true)
                    Text("Income").tag(false)
                    
                }.pickerStyle(.segmented)
                    .fontWeight(.medium)
                
                DatePicker("Date", selection: $date, displayedComponents: .date).datePickerStyle(.compact)
                    .fontWeight(.medium)
                
                Picker("Category", selection: $category){
                    ForEach(Categories, id: \.self){
                        category in Text(category)
                    }
                }.pickerStyle(.navigationLink)
                    .fontWeight(.medium)
                
                TextField("Amount of Income or Expense", text: $amount)
                    .multilineTextAlignment(.center)
                    .font(.title2)
                    .fontWeight(.bold)
                    .keyboardType(.decimalPad)
                
                TextField("Store Name (Optional)", text: $storeName)
                
                
                TextField("Note (Optional)", text: $notes)
                
                
            }
            .navigationTitle("Add Transaction")
            .toolbar{
                ToolbarItem(placement: .cancellationAction){
                    Button("cancel", systemImage: "xmark"){
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("add transaction", systemImage: "checkmark"){
                        saveTransaction()
                        
                    }
                }
            }
            
        }
        
    }
    func saveTransaction() {
        guard let amountValue = Double(amount) else {return}
        let Transaction = Transaction(amount: amountValue, category: category, date: date, note: notes, isExpense: isExpense)
        modelContex.insert(Transaction)
        dismiss()
    }
}


#Preview {
    addTransactionView()
}
