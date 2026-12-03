//
//  GoldButton.swift
//  MagicApp
//
//  Created by Jonathan Casillas Mora on 02/12/26.
//

import SwiftUI

// Botón de la mesa: texto dorado, fondo oscuro translúcido y borde dorado.
struct GoldButton: View {

    let title: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 20, weight: .bold, design: .serif))
                .foregroundColor(Color.casinoGold)
                .frame(maxWidth: .infinity, minHeight: 50)
        }
        .background(Color.black.opacity(0.35))
        .clipShape(RoundedRectangle(cornerRadius: 10))
        .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.casinoGold, lineWidth: 1.5))
    }
}

#Preview {
    GoldButton(title: "Pedir") {}
        .padding()
        .background(Color.feltTop)
}
