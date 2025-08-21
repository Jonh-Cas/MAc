//
//  MagicAppApp.swift
//  MagicApp
//
//  Created by Jonathan Casillas on 25/05/25.
//

import SwiftUI

@main
struct MagicApp: App {
    
    @StateObject var mainNavigationViewModel = MainNavigationViewModel()
    
    var body: some Scene {
        WindowGroup {
           MainNavigationView()
                .environmentObject(mainNavigationViewModel)
        }
    }
}
