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

    private let gold = Color(hex: "#D4AF37")
    private let feltTop = Color(hex: "#1B5E3F")
    private let feltBottom = Color(hex: "#062818")

    private var isPlayerTurn: Bool { viewModel.phase == .playerTurn }

    private var outcome: BlackJackViewModel.Outcome? {
        if case .finished(let outcome) = viewModel.phase { return outcome }
        return nil
    }

    var body: some View {
        ZStack {
            RadialGradient(
                colors: [feltTop, feltBottom],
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
                        .foregroundColor(gold)
                        .padding(.horizontal, 24)
                        .padding(.vertical, 10)
                        .background(Color.black.opacity(0.35))
                        .overlay(Capsule().stroke(gold, lineWidth: 1.5))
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
            .foregroundColor(gold)
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
            .overlay(Capsule().stroke(gold.opacity(0.6), lineWidth: 1))
    }

    private func handSection(title: String, value: Int, cards: [Card], hidesSecondCard: Bool) -> some View {
        VStack(spacing: 10) {
            Text("\(title): \(value)")
                .font(.system(size: 20, weight: .bold, design: .serif))
                .foregroundColor(gold)

            HStack(spacing: -30) {
                ForEach(Array(cards.enumerated()), id: \.element.id) { index, card in
                    cardView(card, isFaceDown: hidesSecondCard && index == 1)
                        .transition(.move(edge: .top).combined(with: .opacity))
                }
            }
            .frame(height: 120)
        }
    }

    // Carta con volteo sobre el eje Y: boca abajo muestra red_back.
    private func cardView(_ card: Card, isFaceDown: Bool) -> some View {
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
                .font(.system(size: 20, weight: .bold, design: .serif))
                .foregroundColor(gold)
                .frame(maxWidth: .infinity, minHeight: 50)
        }
        .background(Color.black.opacity(0.35))
        .clipShape(RoundedRectangle(cornerRadius: 10))
        .overlay(RoundedRectangle(cornerRadius: 10).stroke(gold, lineWidth: 1.5))
    }
}

#Preview {
    BlackJackView()
}
