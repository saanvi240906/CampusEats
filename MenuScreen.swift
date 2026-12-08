//
//  MenuScreen.swift
//  CampusEats
//
//  Created by Saanvi Soin on 07/08/26.
//

import SwiftUI

struct MenuScreen: View {
    @Environment(CanteenStore.self) private var store
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                Text(store.menuSummary)
                    .font(.subheadline)
                    .cardStyle()
                    .padding()
                
                List {
                    MenuSectionView(items: store.menu)
                }
                .listStyle(.plain)
            }
            .navigationTitle("Campus Eats")
        }
    }
}

#Preview {
    MenuScreen()
        .environment(CanteenStore())
}
