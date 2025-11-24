//
//  learningDataStructuresApp.swift
//  learningDataStructures
//
//  Created by Josiah Carver on 11/24/25.
//

import SwiftUI
import SwiftData

@main
struct learningDataStructuresApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: Transaction.self)
    }
}
