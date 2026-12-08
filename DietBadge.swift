//
//  DietBadge.swift
//  CampusEats
//
//  Created by Saanvi Soin on 07/08/26.
//

import SwiftUI
struct DietBadge: View {
    let title: String
    let symbolName: String
    let isVeg: Bool
    var body: some View {
        HStack {
            Image(systemName: symbolName)
            Text(title)
                .font(.caption2)
                .foregroundColor(isVeg ? .green : .red)
        }
    }
}

#Preview {
    VStack(spacing: 12) {
    DietBadge(title: "Veg", symbolName: "leaf.fill", isVeg: true)
    DietBadge(title: "Non-Veg", symbolName: "flame.fill", isVeg: false)
    }
    .padding()
}
