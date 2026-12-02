//
//  NumberPickerSheet.swift
//  MagicApp
//

import SwiftUI

struct NumberPickerSheet: View {

    let range: ClosedRange<Int>
    let selectedNumber: Int?
    let onSelect: (Int) -> Void
    let onClose: () -> Void

    private let columns: [GridItem] = Array(repeating: GridItem(.flexible()), count: 5)

    var body: some View {
        VStack(spacing: 20) {
            HStack {
                Text("Elige un número")
                    .font(.system(size: 20))
                    .fontWeight(.bold)
                Spacer()
                Button("Cerrar") {
                    onClose()
                }
                .fontWeight(.bold)
            }

            LazyVGrid(columns: columns, spacing: 12) {
                ForEach(Array(range), id: \.self) { number in
                    let isSelected = number == selectedNumber
                    Button {
                        onSelect(number)
                    } label: {
                        Text("\(number)")
                            .font(.system(size: 20))
                            .fontWeight(.bold)
                            .foregroundStyle(isSelected ? .white : .black)
                            .frame(maxWidth: .infinity, minHeight: 50)
                            .background(isSelected ? Color.blue : Color(hex: "#E5E5EA"))
                            .cornerRadius(10)
                    }
                }
            }

            Spacer()
        }
        .padding(20)
    }
}

#Preview {
    NumberPickerSheet(
        range: 1...20,
        selectedNumber: 7,
        onSelect: { _ in },
        onClose: {}
    )
}
