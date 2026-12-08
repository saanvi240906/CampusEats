//
//  MenuRow.swift
//  CampusEats
//
//  Created by Saanvi Soin on 07/08/26.
//

import SwiftUI
struct MenuRow: View {
    let item : MenuItem
    var body: some View {
        HStack(spacing: 12){
            Image(systemName: item.categoryIcon)
                .font(.title3)
                .frame(width: 32)
            VStack(alignment: .leading, spacing: 3){
                Text(item.name)
                    .font(.headline)
                    .foregroundColor(.primary)
                Text(item.subtitleText)
                    .font(.caption)
                    .foregroundColor(.secondary)
                
                DietBadge(title: item.dietTitle,
                          symbolName: item.dietSymbol,
                          isVeg: item.isVeg)
            }
            Spacer()
            VStack(alignment: .trailing, spacing: 4){
                Text(item.priceText)
                    .font(.subheadline)
                    .bold(true)
                Text(item.availabilityText)
                    .font(.caption2)
                    .foregroundStyle(item.isAvailable ? Color.secondary : .red)
                    
            }

        }
        .padding(.vertical,4)
    }
}

#Preview {
    MenuRow(item: MenuItem(name: "Paneer Thali",
    category: .mains,
    diet: .veg,
    price: 150,
    isAvailable: true))
    .padding()
}
