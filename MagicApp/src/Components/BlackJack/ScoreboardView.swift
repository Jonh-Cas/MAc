//
//  ScoreboardView.swift
//  MagicApp
//
//  Created by Jonathan Casillas Mora on 02/12/26.
//

import SwiftUI

// Marcador de la sesión: ganadas, perdidas y empates.
struct ScoreboardView: View {

    let wins: Int
    let losses: Int
    let pushes: Int

    var body: some View {
        Text("Ganadas \(wins) · Perdidas \(losses) · Empates \(pushes)")
            .font(.system(size: 16, weight: .semibold, design: .serif))
            .foregroundColor(Color.casinoGold)
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
            .overlay(Capsule().stroke(Color.casinoGold.opacity(0.6), lineWidth: 1))
    }
}

#Preview {
    ScoreboardView(wins: 3, losses: 2, pushes: 1)
        .padding()
        .background(Color.feltTop)
}
