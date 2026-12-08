import Foundation

struct MenuItem: Identifiable {
    let id = UUID()
    let formatter = MenuFormatter()
    var name: String
    var category: MenuCategory
    var diet: DietType
    var price: Double
    var isAvailable: Bool
    
    var categoryTitle: String {
        formatter.categoryTitle(for: category)
    }
    
    var categoryIcon: String {
        formatter.categoryIcon(for: category)
    }
    
    var dietTitle: String {
        formatter.dietTitle(for: diet)
    }
    
    var dietSymbol: String {
        formatter.dietSymbol(for: diet)
    }
    
    var isVeg: Bool {
        formatter.isVeg(diet)
    }
    
    var priceText: String {
        String(format: "Rs. %.0f", price)
    }
    
    var subtitleText: String {
        "\(categoryTitle) · \(dietTitle)"
    }
    
    var availabilityText: String {
        isAvailable ? "Available" : "Sold out"
    }
}
