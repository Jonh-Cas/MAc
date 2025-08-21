//
//  TextInput.swift
//  MagicApp
//
//  Created by Jonathan Casillas on 28/05/25.
//

import SwiftUI

struct TextInput: View {
    
    @Binding var text: String
    let placeholder: String?
    let keyboardType: UIKeyboardType
    
    var body: some View {
        ZStack {
            if text.isEmpty {
                Text(placeholder ?? "")
                    .foregroundColor(Color(hex: "#D8D8D8"))
                    .frame(maxWidth: .infinity, alignment: .leading )
                    .padding(.leading, 10)
            }
               
            TextField("", text: $text)
                .foregroundStyle(.white)
                .keyboardType(keyboardType)
                .padding(10)
            
        }
        .overlay( RoundedRectangle(cornerRadius: 8).stroke(Color.white) )
        .padding()
    }
}

#Preview {
    TextInput(
        text: .constant(""),
        placeholder: "Ingresa hasta que número te adivino",
        keyboardType: .asciiCapableNumberPad
    )
}
