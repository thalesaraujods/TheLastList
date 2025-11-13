import Foundation
import SwiftUI
import SwiftData
import Combine

final class ShoppingListViewModel: ObservableObject {
    
    func createItem(newItem: ShoppingItem, modelContext: ModelContext) {
        modelContext.insert(newItem)
    }
    
    func deleteItem(at indexSet: IndexSet, items: [ShoppingItem], modelContext: ModelContext) {
        for index in indexSet {
            logger.debug("Índice removido: \(index)")
            let itemToDelete = items[index]
            modelContext.delete(itemToDelete)
        }
    }
}

//MARK: - Looger
import os.log
private let logger = Logger(category: "ShoppingListViewModel")
