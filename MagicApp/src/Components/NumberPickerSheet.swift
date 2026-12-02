//
//  NumberPickerSheet.swift
//  MagicApp
//

import SwiftUI

struct NumberPickerSheet: View {

    let numbers: [Int]
    let onAnswer: (Bool) -> Void
    let onClose: () -> Void

    private let columns: [GridItem] = Array(repeating: GridItem(.flexible()), count: 5)

    var body: some View {
        VStack(spacing: 20) {
            HStack {
                Text("¿Está tu número en esta hoja?")
                    .font(.system(size: 20))
                    .fontWeight(.bold)
                    .multilineTextAlignment(.leading)
                Spacer()
                Button("Cerrar") {
                    onClose()
                }
                .fontWeight(.bold)
            }

            ScrollView {
                LazyVGrid(columns: columns, spacing: 12) {
                    ForEach(numbers, id: \.self) { number in
                        Text("\(number)")
                            .font(.system(size: 20))
                            .fontWeight(.bold)
                            .foregroundStyle(.black)
                            .frame(maxWidth: .infinity, minHeight: 50)
                            .background(Color(hex: "#E5E5EA"))
                            .cornerRadius(10)
                    }
                }
            }

            HStack(spacing: 12) {
                answerButton(title: "Sí", color: .green) { onAnswer(true) }
                answerButton(title: "No", color: .red) { onAnswer(false) }
            }
        }
        .padding(20)
    }

    private func answerButton(title: String, color: Color, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 20))
                .fontWeight(.bold)
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity, minHeight: 50)
                .background(color)
                .cornerRadius(10)
        }
    }
}

#Preview {
    NumberPickerSheet(
        numbers: [1, 3, 5, 7, 9, 11, 13, 15, 17, 19],
        onAnswer: { _ in },
        onClose: {}
    )
}
