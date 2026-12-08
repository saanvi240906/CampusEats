//
//  MenuSectionView.swift
//  CampusEats
//
//  Created by Saanvi Soin on 07/08/26.
//

import SwiftUI

struct MenuSectionView: View {
    let items: [MenuItem]
    var body: some View {
        Section {
        ForEach(items) { item in
        MenuRow(item: item)
        }
        } header: {
        Text("Menu")
        } footer: {
        Text("Prices include taxes. Sold-out dishes cannot be added to the cart.")
        }
    }
}

#Preview {
    List{
        MenuSectionView(items: CanteenStore().menu)
    }
}
