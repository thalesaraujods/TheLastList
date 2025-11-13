import Foundation

struct ShoppingItemJSON: Codable, Identifiable {
    var id: UUID
    var name: String
    var quantity: Int
    var unit: ItemUnit
    var category: ItemCategory
}

/// Service responsible for loading items from JSON file
class ItemService {
    /// Loads items from the items.json file
    /// - Returns: Array of Item objects, or empty array if loading fails
    static func loadItems() -> [ShoppingItem] {
        guard let url = Bundle.main.url(forResource: "items", withExtension: "json") else {
            logger.debug("Error: items.json file not found in bundle")
            return []
        }
        
        do {
            let data = try Data(contentsOf: url)
            let decoder = JSONDecoder()
            let items = try decoder.decode([ShoppingItemJSON].self, from: data)
            return items.map { json in
                ShoppingItem(
                    id: json.id,
                    name: json.name,
                    quantity: json.quantity,
                    unit: json.unit,
                    category: json.category
                )
            }
        } catch {
            logger.debug("Error decoding JSON: \(error.localizedDescription)")
            return []
        }
    }
}

//MARK: - Looger
import os.log
private let logger = Logger(for: ItemService.self)
