//
//  TheLastListApp.swift
//  TheLastList
//
//  Created by Thales Araújo on 06/11/25.
//

import SwiftUI
import SwiftData

@main
struct TheLastListApp: App {
    var body: some Scene {
        WindowGroup {
            ShoppingListView()
        }
        .modelContainer(for: ShoppingItem.self)
    }
}
