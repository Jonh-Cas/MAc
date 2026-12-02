//
//  IGuessYourNumberViewModel.swift
//  MagicApp
//
//  Created by Jonathan Casillas on 28/05/25.
//

import Foundation
import Combine

extension IGuessYourNumberView {
    
    final class IGuessYourNumberViewModel: ObservableObject {
        
        @Published var text: String = ""
        @Published var numberTemplates: Int = 0
        @Published var arrayNumbers: [Int] = []
        // Número elegido por plantilla. Clave: índice de plantilla. Valor: número de pickerRange.
        @Published var templateNumbers: [Int: Int] = [:]
        // Respuesta por hoja. Clave: índice de hoja. true = Sí, false = No. Sin clave = sin respuesta.
        @Published var templateAnswers: [Int: Bool] = [:]
        // Plantilla cuyo sheet está abierto. nil = ninguna.
        @Published var activeTemplate: Int? = nil
        @Published var isNumberPickerPresented: Bool = false
        let pickerRange: ClosedRange<Int> = 1...20
        private let limitedText: Int = 3
        private var cancellables = Set<AnyCancellable>()
        
        init() {
            $text
                .debounce(for: .milliseconds(10) , scheduler: DispatchQueue.main)
                .map { input in
                    return String(input.prefix(self.limitedText))
                }
                .assign(to: \.text, on: self)
                .store(in: &cancellables)
        }
        
        func filterLettersAndSpecilaChars( text: String ) -> String {
            let filteredText = text.filter { ("0"..."9").contains($0) }
            return filteredText
        }
        
        
        func actionButton() {
            arrayNumbers = []
            templateNumbers = [:]
            templateAnswers = [:]
            if text.isEmpty { return }
            if Int(text) ?? 0 < 5 { return }
            let number = Float(text) ?? 0
            let numbLog = log2(number)

                numberTemplates = Int(numbLog + 1)
                print(numberTemplates)
            
                for number in 0..<numberTemplates {
                    arrayNumbers.append( number )
                }
        }

        func openNumberPicker(for template: Int) {
            activeTemplate = template
            isNumberPickerPresented = true
        }

        func selectNumber(_ number: Int) {
            guard let template = activeTemplate else { return }
            templateNumbers[template] = number
            closeNumberPicker()
        }

        func answer(_ isYes: Bool) {
            guard let template = activeTemplate else { return }
            templateAnswers[template] = isYes
            closeNumberPicker()
        }

        func closeNumberPicker() {
            isNumberPickerPresented = false
            activeTemplate = nil
        }

    }
    
}
