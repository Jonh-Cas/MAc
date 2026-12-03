//
//  Card.swift
//  MagicApp
//
//  Created by Jonathan Casillas Mora on 02/12/26.
//

import Foundation

enum Suit: String, CaseIterable {
    case clubs = "C", diamonds = "D", hearts = "H", spades = "S"
}

enum Rank: String, CaseIterable {
    case two = "2", three = "3", four = "4", five = "5", six = "6", seven = "7",
         eight = "8", nine = "9", ten = "10", jack = "J", queen = "Q", king = "K", ace = "A"

    // 2...10 su número; J, Q, K = 10; A = 11 (el ajuste a 1 lo hace el ViewModel).
    var baseValue: Int {
        switch self {
        case .jack, .queen, .king: return 10
        case .ace: return 11
        default: return Int(rawValue) ?? 0
        }
    }
}

struct Card: Identifiable, Hashable {
    let id = UUID()
    let rank: Rank
    let suit: Suit

    // Nombre del asset: rank + suit, p. ej. "10H", "AS", "QD".
    var imageName: String { rank.rawValue + suit.rawValue }
}
