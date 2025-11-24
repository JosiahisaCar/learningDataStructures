//
//  ContentView.swift
//  learningDataStructures
//
//  Created by Josiah Carver on 11/24/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView{
            Tab("View", systemImage:"dollarsign") {
                transactionViews()
            }
            Tab("entry", systemImage: "checkmark") {
                addTransactionView()
            }
            
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
