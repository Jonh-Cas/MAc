//
//  BlackJackViewModel.swift
//  MagicApp
//
//  Created by Jonathan Casillas Mora on 02/12/26.
//

import SwiftUI

extension BlackJackView {

    final class BlackJackViewModel: ObservableObject {

        @Published var playerCards: [Card] = []
        @Published var dealerCards: [Card] = []
        // true mientras la segunda carta del crupier está boca abajo.
        @Published var isDealerCardHidden: Bool = true
        @Published var phase: Phase = .playerTurn
        @Published var wins: Int = 0
        @Published var losses: Int = 0
        @Published var pushes: Int = 0
        private var deck: [Card] = []
        // Pausa entre cartas del crupier, en segundos.
        private let dealerDelay: TimeInterval = 0.6

        enum Phase: Equatable {
            case playerTurn
            case dealerTurn
            case finished(Outcome)
        }

        enum Outcome: Equatable {
            case playerBlackjack
            case playerWin
            case dealerBust
            case playerBust
            case dealerWin
            case push

            var title: String {
                switch self {
                case .playerBlackjack: return "¡Blackjack!"
                case .playerWin: return "¡Ganaste!"
                case .dealerBust: return "El crupier se pasó"
                case .playerBust: return "Te pasaste"
                case .dealerWin: return "Perdiste"
                case .push: return "Empate"
                }
            }
        }

        // MARK: - Acciones

        // Mazo nuevo de 52 cartas barajado, reparte 2 y 2, y revisa blackjack natural.
        func newHand() {
            deck = Suit.allCases.flatMap { suit in
                Rank.allCases.map { Card(rank: $0, suit: suit) }
            }.shuffled()
            isDealerCardHidden = true
            phase = .playerTurn

            withAnimation(.easeOut(duration: 0.4)) {
                playerCards = []
                dealerCards = []
                playerCards.append(drawCard())
                dealerCards.append(drawCard())
                playerCards.append(drawCard())
                dealerCards.append(drawCard())
            }

            checkNaturals()
        }

        func hit() {
            guard phase == .playerTurn else { return }
            withAnimation(.easeOut(duration: 0.4)) {
                playerCards.append(drawCard())
            }
            let total = value(of: playerCards)
            if total > 21 {
                revealDealerCard()
                finish(.playerBust)
            } else if total == 21 {
                stand()
            }
        }

        func stand() {
            guard phase == .playerTurn else { return }
            phase = .dealerTurn
            revealDealerCard()
            playDealerStep()
        }

        // MARK: - Valores

        // Suma baseValue y resta 10 por cada As mientras la suma pase de 21.
        func value(of cards: [Card]) -> Int {
            var total = cards.reduce(0) { $0 + $1.rank.baseValue }
            var aces = cards.filter { $0.rank == .ace }.count
            while total > 21 && aces > 0 {
                total -= 10
                aces -= 1
            }
            return total
        }

        var playerValue: Int { value(of: playerCards) }

        // Solo la primera carta mientras la segunda está oculta.
        var dealerVisibleValue: Int {
            if isDealerCardHidden {
                return value(of: Array(dealerCards.prefix(1)))
            }
            return value(of: dealerCards)
        }

        // MARK: - Lógica interna

        // Voltea la carta oculta del crupier con animación.
        private func revealDealerCard() {
            withAnimation(.easeInOut(duration: 0.5)) {
                isDealerCardHidden = false
            }
        }

        private func drawCard() -> Card {
            deck.removeLast()
        }

        private func checkNaturals() {
            let playerNatural = value(of: playerCards) == 21
            let dealerNatural = value(of: dealerCards) == 21
            guard playerNatural || dealerNatural else { return }
            revealDealerCard()
            if playerNatural && dealerNatural {
                finish(.push)
            } else if playerNatural {
                finish(.playerBlackjack)
            } else {
                finish(.dealerWin)
            }
        }

        // El crupier pide una carta cada dealerDelay segundos hasta tener 17 o más.
        private func playDealerStep() {
            guard phase == .dealerTurn else { return }
            if value(of: dealerCards) < 17 {
                DispatchQueue.main.asyncAfter(deadline: .now() + dealerDelay) { [weak self] in
                    guard let self, self.phase == .dealerTurn else { return }
                    withAnimation(.easeOut(duration: 0.4)) {
                        self.dealerCards.append(self.drawCard())
                    }
                    self.playDealerStep()
                }
            } else {
                resolve()
            }
        }

        private func resolve() {
            let player = value(of: playerCards)
            let dealer = value(of: dealerCards)
            if dealer > 21 {
                finish(.dealerBust)
            } else if player > dealer {
                finish(.playerWin)
            } else if player < dealer {
                finish(.dealerWin)
            } else {
                finish(.push)
            }
        }

        private func finish(_ outcome: Outcome) {
            phase = .finished(outcome)
            switch outcome {
            case .playerBlackjack, .playerWin, .dealerBust:
                wins += 1
            case .playerBust, .dealerWin:
                losses += 1
            case .push:
                pushes += 1
            }
        }
    }
}
