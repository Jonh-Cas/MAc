//
//  PlayingCardView.swift
//  MagicApp
//
//  Created by Jonathan Casillas Mora on 02/12/26.
//

import SwiftUI

// Carta con volteo sobre el eje Y: boca abajo muestra red_back.
struct PlayingCardView: View {

    let card: Card
    let isFaceDown: Bool

    var body: some View {
        ZStack {
            cardImage(card.imageName)
                .opacity(isFaceDown ? 0 : 1)
            cardImage("red_back")
                .opacity(isFaceDown ? 1 : 0)
                .rotation3DEffect(.degrees(180), axis: (x: 0, y: 1, z: 0))
        }
        .rotation3DEffect(.degrees(isFaceDown ? 180 : 0), axis: (x: 0, y: 1, z: 0))
    }

    private func cardImage(_ name: String) -> some View {
        Image(name)
            .resizable()
            .scaledToFit()
            .frame(width: 80)
            .clipShape(RoundedRectangle(cornerRadius: 6))
            .shadow(color: .black.opacity(0.5), radius: 4, x: 2, y: 3)
    }
}

#Preview {
    HStack {
        PlayingCardView(card: Card(rank: .ace, suit: .spades), isFaceDown: false)
        PlayingCardView(card: Card(rank: .ten, suit: .hearts), isFaceDown: true)
    }
    .padding()
    .background(Color.feltTop)
}
