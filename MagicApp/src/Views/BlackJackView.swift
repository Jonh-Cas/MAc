//
//  BlackJackView.swift
//  MagicApp
//
//  Created by Jonathan Casillas Mora on 02/12/26.
//

import SwiftUI

struct BlackJackView: View {

    @StateObject var viewModel = BlackJackViewModel()
    let size = FrameSize()

    private var isPlayerTurn: Bool { viewModel.phase == .playerTurn }

    private var outcome: BlackJackViewModel.Outcome? {
        if case .finished(let outcome) = viewModel.phase { return outcome }
        return nil
    }

    var body: some View {
        ZStack {
            RadialGradient(
                colors: [.feltTop, .feltBottom],
                center: .center,
                startRadius: 50,
                endRadius: size.height * 0.6
            )
            .ignoresSafeArea()

            VStack(spacing: 20) {
                scoreboard

                handSection(
                    title: "Crupier",
                    value: viewModel.dealerVisibleValue,
                    cards: viewModel.dealerCards,
                    hidesSecondCard: viewModel.isDealerCardHidden
                )

                Spacer()

                if let outcome {
                    Text(outcome.title)
                        .font(.system(size: 30, weight: .bold, design: .serif))
                        .foregroundColor(Color.casinoGold)
                        .padding(.horizontal, 24)
                        .padding(.vertical, 10)
                        .background(Color.black.opacity(0.35))
                        .overlay(Capsule().stroke(Color.casinoGold, lineWidth: 1.5))
                        .clipShape(Capsule())
                }

                Spacer()

                handSection(
                    title: "Tú",
                    value: viewModel.playerValue,
                    cards: viewModel.playerCards,
                    hidesSecondCard: false
                )

                controls
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 40)
        }
        .onAppear {
            if viewModel.playerCards.isEmpty {
                viewModel.newHand()
            }
        }
    }

    // MARK: - Subvistas

    private var scoreboard: some View {
        Text("Ganadas \(viewModel.wins) · Perdidas \(viewModel.losses) · Empates \(viewModel.pushes)")
            .font(.system(size: 16, weight: .semibold, design: .serif))
            .foregroundColor(Color.casinoGold)
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
            .overlay(Capsule().stroke(Color.casinoGold.opacity(0.6), lineWidth: 1))
    }

    private func handSection(title: String, value: Int, cards: [Card], hidesSecondCard: Bool) -> some View {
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

    private var controls: some View {
        VStack(spacing: 12) {
            HStack(spacing: 12) {
                GoldButton(title: "Pedir") { viewModel.hit() }
                GoldButton(title: "Plantarse") { viewModel.stand() }
            }
            .disabled(!isPlayerTurn)
            .opacity(isPlayerTurn ? 1 : 0.5)

            if outcome != nil {
                GoldButton(title: "Nueva mano") { viewModel.newHand() }
            }
        }
    }
}

#Preview {
    BlackJackView()
}
