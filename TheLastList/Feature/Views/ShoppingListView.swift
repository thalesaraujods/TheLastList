import SwiftUI
import SwiftData

struct ShoppingListView: View {
    
    @Environment(\.modelContext) private var modelContext
    @StateObject private var viewModel = ShoppingListViewModel()
    @State private var isEditorPresented = false
    
    @Query(sort: \ShoppingItem.name) private var items: [ShoppingItem]
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(items) { item in
                    ShoppingItemRowView(item: item)
                }
                .onDelete { indexSet in
                    viewModel.deleteItem(at: indexSet, items: items, modelContext: modelContext)
                }
                .onMove { indexSetFrom, newOffset in
                   
                }
            }
            .navigationTitle("Lista de Compras")
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    AddItemButton(isActive: $isEditorPresented)
                }
            }
            .sheet(isPresented: $isEditorPresented) {
                ShoppingItemEditor(viewModel: viewModel)
            }
        }
        .onAppear {
            if items.isEmpty {
                ShoppingItem.insertSampleData(modelContext: modelContext)
            }
        }
    }
}

private struct AddItemButton: View {
    @Binding var isActive: Bool
    
    var body: some View {
        Button {
            isActive = true
        } label: {
            Label("Add an item", systemImage: "plus")
        }
    }
}

#Preview {
    ModelContainerPreview(ModelContainer.sample) {
        ShoppingListView()
    }
}
