import SwiftUI
import SwiftData

/// Represents a single item within a shopping list
@Model final class ShoppingItem {
    /// Unique identifier for the item
    var id: UUID
    
    /// Name of the item
    var name: String
    
    /// Quantity of the item
    var quantity: Int
    
    /// Unit of measurement for the item
    var unit: ItemUnit
    
    /// Category classification of the item
    var category: ItemCategory
    
    /// Initializer for creating an Item
    init(id: UUID = UUID(), name: String, quantity: Int, unit: ItemUnit, category: ItemCategory) {
        self.id = id
        self.name = name
        self.quantity = quantity
        self.unit = unit
        self.category = category
    }
}

/// Unit of measurement for shopping list items
enum ItemUnit: String, CaseIterable, Codable {
    case unit = "unit"
    case pack = "pack"
    case box = "box"
    case kg = "kg"
    case g = "g"
    case L = "L"
    case ml = "ml"
}

/// Category classification for shopping list items
enum ItemCategory: String, CaseIterable, Codable {
    case produce = "produce"
    case bakery = "bakery"
    case butcher = "butcher"
    case dairy = "dairy"
    case beverages = "beverages"
    case cleaning = "cleaning"
    case hygiene = "hygiene"
    case others = "others"
}
