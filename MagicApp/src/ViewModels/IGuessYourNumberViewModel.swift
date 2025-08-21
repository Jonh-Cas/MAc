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
        
    }
    
}
