//
//  CampusEatsApp.swift
//  CampusEats
//
//  Created by Saanvi Soin on 07/08/26.
//

import SwiftUI

@main
struct CampusEatsApp: App {
   @State private var store = CanteenStore()
    var body: some Scene {
        WindowGroup {
            MenuScreen()
                .environment(store)
        }
    }
}
