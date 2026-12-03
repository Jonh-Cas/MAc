//
//  BlackJackOutcome.swift
//  MagicApp
//
//  Created by Jonathan Casillas Mora on 02/12/26.
//

import Foundation

// Resultado de una mano de Blackjack.
enum BlackJackOutcome: Equatable {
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
