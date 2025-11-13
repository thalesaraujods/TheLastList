import SwiftUI

/// Represents a shopping list containing multiple items
struct ShoppingList: Identifiable {
    /// Unique identifier for the list
    var id = UUID()
    
    /// Name of the shopping list
    var name: String
    
    /// Optional image associated with the list
    var image: Image?
    
    /// Array of items in the shopping list
    var itemList: [ShoppingList]
}
