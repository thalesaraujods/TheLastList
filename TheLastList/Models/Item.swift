import SwiftUI

/// Represents a single item within a shopping list
struct Item: Identifiable {
    /// Unique identifier for the item
    var id = UUID()
    
    /// Name of the item
    var name: String
    
    /// Quantity of the item
    var quantity: Int
    
    /// Unit of measurement for the item
    var unit: ItemUnit
    
    /// Category classification of the item
    var category: ItemCategory
}

/// Unit of measurement for shopping list items
enum ItemUnit: String, CaseIterable {
    case unit = "unit"
    case pack = "pack"
    case box = "box"
    case kg = "kg"
    case g = "g"
    case L = "L"
    case ml = "ml"
}

/// Category classification for shopping list items
enum ItemCategory: String, CaseIterable {
    case produce = "produce"
    case bakery = "bakery"
    case butcher = "butcher"
    case dairy = "dairy"
    case beverages = "beverages"
    case cleaning = "cleaning"
    case hygiene = "hygiene"
    case others = "others"
}
