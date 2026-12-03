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
        // Respuesta por hoja. Clave: índice de hoja. true = Sí, false = No. Sin clave = sin respuesta.
        @Published var templateAnswers: [Int: Bool] = [:]
        // Máximo del truco, tomado del TextInput al presionar "Crear plantillas". 0 = sin hojas.
        @Published var maxNumber: Int = 0
        // Plantilla cuyo sheet está abierto. nil = ninguna.
        @Published var activeTemplate: Int? = nil
        @Published var isNumberPickerPresented: Bool = false
        // Resultado del último "Adivinar". nil = combinación inválida (0 o mayor que maxNumber).
        @Published var guessedNumber: Int? = nil
        // Controla la presentación del alert de resultado.
        @Published var isResultPresented: Bool = false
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
            templateAnswers = [:]
            maxNumber = 0
            guessedNumber = nil
            isResultPresented = false
            if text.isEmpty { return }
            if Int(text) ?? 0 < 5 { return }
            maxNumber = Int(text) ?? 0
            let number = Float(text) ?? 0
            let numbLog = log2(number)

                numberTemplates = Int(numbLog + 1)
                print(numberTemplates)
            
                for number in 0..<numberTemplates {
                    arrayNumbers.append( number )
                }
        }

        // true si hay hojas y todas tienen respuesta Sí o No.
        var allAnswered: Bool {
            !arrayNumbers.isEmpty && arrayNumbers.allSatisfy { templateAnswers[$0] != nil }
        }

        // Suma 1 << k por cada hoja k respondida con Sí.
        func guess() {
            let sum = templateAnswers
                .filter { $0.value }
                .reduce(0) { $0 + (1 << $1.key) }
            guessedNumber = (maxNumber >= 1 && (1...maxNumber).contains(sum)) ? sum : nil
            isResultPresented = true
        }

        // Limpia respuestas y resultado para el siguiente espectador. Mantiene hojas, maxNumber y text.
        func resetForNextSpectator() {
            templateAnswers = [:]
            guessedNumber = nil
        }

        // true si hay algo que limpiar: texto en el TextInput u hojas creadas.
        var canReset: Bool {
            !text.isEmpty || !arrayNumbers.isEmpty
        }

        // Devuelve la pantalla al estado inicial: sin texto, hojas, respuestas ni resultado.
        func resetAll() {
            text = ""
            arrayNumbers = []
            templateAnswers = [:]
            maxNumber = 0
            numberTemplates = 0
            guessedNumber = nil
            isResultPresented = false
        }

        // Números de 1...maxNumber con el bit `template` encendido, en orden ascendente.
        func numbers(for template: Int) -> [Int] {
            guard maxNumber >= 1 else { return [] }
            return (1...maxNumber).filter { $0 & (1 << template) != 0 }
        }

        func openNumberPicker(for template: Int) {
            activeTemplate = template
            isNumberPickerPresented = true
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
