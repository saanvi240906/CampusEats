import Foundation

struct MenuFormatter {
    
    func categoryTitle(for category: MenuCategory) -> String {
        switch category {
        case .snacks:
            return "Snacks"
        case .mains:
            return "Mains"
        case .beverages:
            return "Beverages"
        case .desserts:
            return "Desserts"
        }
    }
    
    func categoryIcon(for category: MenuCategory) -> String {
        switch category {
        case .snacks:
            return "takeoutbag.and.cup.and.straw.fill"
        case .mains:
            return "fork.knife"
        case .beverages:
            return "cup.and.saucer.fill"
        case .desserts:
            return "birthday.cake.fill"
        }
    }
    
    func dietTitle(for diet: DietType) -> String {
        switch diet {
        case .veg:
            return "Vegetarian"
        case .nonVeg:
            return "Non-Vegetarian"
        }
    }
    
    func dietSymbol(for diet: DietType) -> String {
        switch diet {
        case .veg:
            return "leaf.fill"
        case .nonVeg:
            return "flame.fill"
        }
    }
    
    func isVeg(_ diet: DietType) -> Bool {
        switch diet {
        case .veg:
            return true
        case .nonVeg:
            return false
        }
    }
}
