import Foundation
import SwiftData

extension ShoppingItem {
    static func insertSampleData(modelContext: ModelContext) {
        modelContext.insert(ShoppingItem(
            name: "Maçã",
            quantity: 6,
            unit: .unit,
            category: .produce
        ))
        modelContext.insert(ShoppingItem(
            name: "Leite",
            quantity: 2,
            unit: .L,
            category: .dairy
        ))
        modelContext.insert(ShoppingItem(
            name: "Pão Francês",
            quantity: 10,
            unit: .unit,
            category: .bakery
        ))
        modelContext.insert(ShoppingItem(
            name: "Peito de Frango",
            quantity: 1,
            unit: .kg,
            category: .butcher
        ))
        modelContext.insert(ShoppingItem(
            name: "Detergente",
            quantity: 2,
            unit: .unit,
            category: .cleaning
        ))
    }
    
    static func reloadSampleData(modelContext: ModelContext) {
        do {
            try modelContext.delete(model: ShoppingItem.self)
        } catch {
            fatalError(error.localizedDescription)
        }
    }
}
