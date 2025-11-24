//
//  transactionViews.swift
//  learningDataStructures
//
//  Created by Josiah Carver on 11/24/25.
//

import SwiftUI
import SwiftData


struct transactionViews: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \Transaction.date, order: .reverse) var transactions: [Transaction]
    
    @State private var showingAddTransaction: Bool = false
    
    var body: some View {
        NavigationStack{
            List{
                ForEach(transactions) { transaction in
                    HStack {
                        VStack(alignment: .leading) {
                            Text(transaction.category)
                                .font(.headline)
                            Text(transaction.date, style: .date)
                                .font(.caption)
                        }
                        Spacer()
                        Text("$\(transaction.amount, specifier: "%.2f")")
                            .foregroundStyle(transaction.isExpense ? .red : .green)
                    }
                }
                .onDelete(perform: deleteTransactions)
            }
            .navigationTitle("Income & Expenses")
            .toolbar {
                Button("Add"){
                    showingAddTransaction = true
                }
                
            }
            .sheet(isPresented: $showingAddTransaction) {
                addTransactionView()
            }
        }
    }
    func deleteTransactions(at offsets: IndexSet){
        for index in offsets{
            modelContext.delete(transactions[index])
        }
    }
}

#Preview {
    transactionViews()
}
