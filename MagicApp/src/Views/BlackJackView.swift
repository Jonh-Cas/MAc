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
            Color(hex: "#0B3D2E")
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
                        .font(.system(size: 28, weight: .bold))
                        .foregroundColor(.white)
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
            .font(.system(size: 16, weight: .semibold))
            .foregroundColor(.white)
    }

    private func handSection(title: String, value: Int, cards: [Card], hidesSecondCard: Bool) -> some View {
        VStack(spacing: 10) {
            Text("\(title): \(value)")
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(.white)

            HStack(spacing: -30) {
                ForEach(Array(cards.enumerated()), id: \.element.id) { index, card in
                    Image(hidesSecondCard && index == 1 ? "red_back" : card.imageName)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 80)
                }
            }
            .frame(height: 120)
        }
    }

    private var controls: some View {
        VStack(spacing: 12) {
            HStack(spacing: 12) {
                actionButton("Pedir") { viewModel.hit() }
                actionButton("Plantarse") { viewModel.stand() }
            }
            .disabled(!isPlayerTurn)
            .opacity(isPlayerTurn ? 1 : 0.5)

            if outcome != nil {
                actionButton("Nueva mano") { viewModel.newHand() }
            }
        }
    }

    private func actionButton(_ title: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(.white)
                .frame(maxWidth: .infinity, minHeight: 50)
        }
        .background(Color.blue)
        .cornerRadius(10)
    }
}

#Preview {
    BlackJackView()
}
