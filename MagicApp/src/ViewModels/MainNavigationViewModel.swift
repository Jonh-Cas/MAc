//
//  MainNavigationViewModel.swift
//  MagicApp
//
//  Created by Jonathan Casillas on 25/05/25.
//

import Foundation
import SwiftUI


final class MainNavigationViewModel: ObservableObject {
    
    @Published var path = NavigationPath()
    
    func navigateTo(route: Route) {
        path.append(route)
    }
    
    func navigationBack() {
        path.removeLast()
    }
    
}
