import SwiftUI
import Combine
import SwiftData

struct ShoppingItemEditor: View {
    
    let item: ShoppingItem? = nil
    
    @State private var name: String = ""
    @State private var quantity: Int = 0
    @State private var selectedUnit: ItemUnit = .unit
    @State private var selectedCategory: ItemCategory = .bakery
    
    @ObservedObject var viewModel: ShoppingListViewModel
    
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    
    var body: some View {
        NavigationStack {
            Form {
                TextField("Name", text: $name)
                
                Stepper("Quantity: \(quantity)", value: $quantity, in: 0...100)
                
                Picker("Unit", selection: $selectedUnit) {
                    ForEach(ItemUnit.allCases, id: \.self) { item in
                        Text(item.rawValue.lowercased()).tag(item)
                    }
                }
                
                Picker("Category", selection: $selectedCategory) {
                    ForEach(ItemCategory.allCases, id: \.self) { item in
                        Text(item.rawValue.lowercased()).tag(item)
                    }
                }
            }
            .toolbar {
                
                ToolbarItem(placement: .principal) {
                    Text("Editor")
                }
                
                ToolbarItem(placement: .primaryAction) {
                    Button("Save") {
                        let newItem = ShoppingItem(
                            name: name,
                            quantity: quantity,
                            unit: selectedUnit,
                            category: selectedCategory
                        )
                        viewModel.createItem(newItem: newItem, modelContext: modelContext)
                        dismiss()
                    }
                    .disabled(name.isEmpty)
                }
                
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel", role: .cancel) {
                        dismiss()
                    }
                }
            }
        }
    }
}
