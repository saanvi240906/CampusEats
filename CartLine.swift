//
//  CartLine.swift
//  CampusEats
//
//  Created by Saanvi Soin on 07/08/26.
//

import Foundation
struct CartLine: Identifiable {
    let id = UUID()
    var item: MenuItem
    var quantity: Int
    
    var lineTotal: Double {
        item.price * Double(quantity)
    }
    
    var lineTotalText: String {
        String(format: "Rs. %.0f", lineTotal)
    }
    
}
