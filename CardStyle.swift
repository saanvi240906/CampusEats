//
//  CardStyle.swift
//  CampusEats
//
//  Created by Saanvi Soin on 07/08/26.
//

import SwiftUI

struct CardStyle: ViewModifier{
    func body(content: Content) -> some View {
        content
            .padding()
            .frame(maxWidth: .infinity)
            .background(Color.orange.opacity(0.12))
            .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}

extension View {
    func cardStyle() -> some View {
       modifier(CardStyle())
    }
}

