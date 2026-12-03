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
                ScoreboardView(
                    wins: viewModel.wins,
                    losses: viewModel.losses,
                    pushes: viewModel.pushes
                )

                HandView(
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

                HandView(
                    title: "Tú",
                    value: viewModel.playerValue,
                    cards: viewModel.playerCards,
                    hidesSecondCard: false
                )

                BlackJackControlsView(
                    isPlayerTurn: isPlayerTurn,
                    isFinished: outcome != nil,
                    onHit: viewModel.hit,
                    onStand: viewModel.stand,
                    onNewHand: viewModel.newHand
                )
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
}

#Preview {
    BlackJackView()
}
