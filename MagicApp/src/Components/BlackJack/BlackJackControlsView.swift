//
//  BlackJackControlsView.swift
//  MagicApp
//
//  Created by Jonathan Casillas Mora on 02/12/26.
//

import SwiftUI

// Botones de la mano: Pedir y Plantarse (solo activos en el turno del jugador) y Nueva mano al terminar.
struct BlackJackControlsView: View {

    let isPlayerTurn: Bool
    let isFinished: Bool
    let onHit: () -> Void
    let onStand: () -> Void
    let onNewHand: () -> Void

    var body: some View {
        VStack(spacing: 12) {
            HStack(spacing: 12) {
                GoldButton(title: "Pedir", action: onHit)
                GoldButton(title: "Plantarse", action: onStand)
            }
            .disabled(!isPlayerTurn)
            .opacity(isPlayerTurn ? 1 : 0.5)

            if isFinished {
                GoldButton(title: "Nueva mano", action: onNewHand)
            }
        }
    }
}

#Preview {
    BlackJackControlsView(
        isPlayerTurn: false,
        isFinished: true,
        onHit: {},
        onStand: {},
        onNewHand: {}
    )
    .padding()
    .background(Color.feltTop)
}
