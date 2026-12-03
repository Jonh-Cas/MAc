//
//  BlackJackPhase.swift
//  MagicApp
//
//  Created by Jonathan Casillas Mora on 02/12/26.
//

import Foundation

// Fase de una mano de Blackjack.
enum BlackJackPhase: Equatable {
    case playerTurn
    case dealerTurn
    case finished(BlackJackOutcome)
}
