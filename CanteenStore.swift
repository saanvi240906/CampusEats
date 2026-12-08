//
//  CanteenStore.swift
//  CampusEats
//
//  Created by Saanvi Soin on 07/08/26.
//

import Foundation
import Observation

@Observable
 final class CanteenStore {
    var menu: [MenuItem] = [
        MenuItem(name: "Samosa", category: .snacks, diet: .veg, price: 25, isAvailable: true),
        MenuItem(name: "Veg Sandwich", category: .snacks, diet: .veg, price: 60, isAvailable: true),
        MenuItem(name: "Chicken Roll", category: .snacks, diet: .nonVeg, price: 90, isAvailable: true),
        MenuItem(name: "Paneer Thali", category: .mains, diet: .veg
                 , price: 150, isAvailable: true),
        MenuItem(name: "Chiken Biryani", category: .mains, diet: .nonVeg, price: 180, isAvailable: false),
        MenuItem(name: "Masala Chai", category: .beverages, diet: .veg, price: 20, isAvailable: true),
        MenuItem(name: "Cold Coffee", category: .beverages, diet: .veg, price: 70, isAvailable: true),
        MenuItem(name: "Gulab Jamun", category: .desserts, diet: .veg, price: 40, isAvailable: true)
    ]
     
     var cart: [CartLine] = []
    
    var totalDishes: Int {
        return menu.count
    }
     
    var availableCount: Int {
        return menu.filter{$0.isAvailable}.count
    }
     
    var vegCount: Int {
        return menu.filter{$0.isVeg}.count
    }
     
    var menuSummary: String {
        return "Total Dishes: \(totalDishes), Available: \(availableCount), Veg: \(vegCount)"
    }
     
     var isCartEmpty: Bool {
         cart.isEmpty
     }

     var cartItemCount: Int {
         cart.reduce(0) { $0 + $1.quantity }
     }

     var cartTotal: Double {
         cart.reduce(0) { $0 + $1.lineTotal }
     }

     var cartSummary: String {
         "\(cartItemCount) items · \(String(format: "Rs. %.0f", cartTotal))"
     }
    
}
