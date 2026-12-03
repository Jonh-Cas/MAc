//
//  HandView.swift
//  MagicApp
//
//  Created by Jonathan Casillas Mora on 02/12/26.
//

import SwiftUI

// Mano de cartas con su título y valor. Si hidesSecondCard, la segunda carta va boca abajo.
struct HandView: View {

    let title: String
    let value: Int
    let cards: [Card]
    let hidesSecondCard: Bool

    var body: some View {
        VStack(spacing: 10) {
            Text("\(title): \(value)")
                .font(.system(size: 20, weight: .bold, design: .serif))
                .foregroundColor(Color.casinoGold)

            HStack(spacing: -30) {
                ForEach(Array(cards.enumerated()), id: \.element.id) { index, card in
                    PlayingCardView(card: card, isFaceDown: hidesSecondCard && index == 1)
                        .transition(.move(edge: .top).combined(with: .opacity))
                }
            }
            .frame(height: 120)
        }
    }
}

#Preview {
    HandView(
        title: "Crupier",
        value: 10,
        cards: [Card(rank: .king, suit: .clubs), Card(rank: .seven, suit: .diamonds)],
        hidesSecondCard: true
    )
    .padding()
    .background(Color.feltTop)
}
