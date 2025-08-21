//
//  HomeButtons.swift
//  MagicApp
//
//  Created by Jonathan Casillas on 26/05/25.
//

import Foundation

struct HomeButtonStyle: Identifiable {
    let color: String
    let text: String
    let icon: String?
    let route: Route
    let id = UUID()
}
