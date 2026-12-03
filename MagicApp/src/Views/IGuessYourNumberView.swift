//
//  IGuessYourNumber.swift
//  MagicApp
//
//  Created by Jonathan Casillas on 26/05/25.
//

import SwiftUI

struct IGuessYourNumberView: View {
    
    @StateObject var viewModel = IGuessYourNumberViewModel()
    let size = FrameSize()
    
    let greedTwoColumns: [GridItem] = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    let greedThreeColumns: [GridItem] = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible())
        
    ]
    
    var body: some View {
            GeometryReader { proxy in
                Image("background")
                    .scaledToFit()
                    .ignoresSafeArea(.keyboard)
            
            VStack {
                    Text("1.- Elige el rango de números en el que se encuentra el número mágico")
                    .font(.system(size: 20))
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .lineLimit(nil)
                        .multilineTextAlignment(.leading)
                        .truncationMode(.tail)
                
                TextInput(
                    text: $viewModel.text,
                    placeholder: "Ultimo numero que puedes elegir",
                    keyboardType: .asciiCapableNumberPad
                )
                    .frame( maxWidth: .infinity, maxHeight: 50 )
                    .padding(.top, 20)
                    .onChange(of: viewModel.text ) { newValue, transaction in
                        viewModel.text = viewModel.filterLettersAndSpecilaChars(text: newValue)
                    }
                
                Button {
                    viewModel.actionButton()
                } label: {
                   Text("Crear plantillas")
                        .font(.system(size: 20))
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity, maxHeight: 50 )
                }
                .background(Color.blue)
                .frame( maxWidth: size.width * 0.8, maxHeight: 50 )
                .cornerRadius(10)
                .padding(.top, 20)

                Button {
                    viewModel.resetAll()
                } label: {
                   Text("Limpiar")
                        .font(.system(size: 20))
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity, maxHeight: 50 )
                }
                .background(Color.red)
                .frame( maxWidth: size.width * 0.8, maxHeight: 50 )
                .cornerRadius(10)
                .padding(.top, 10)
                .disabled(!viewModel.canReset)
                .opacity(viewModel.canReset ? 1 : 0.5)

                if !viewModel.arrayNumbers.isEmpty {
                    LazyVGrid(columns: greedThreeColumns ) {
                        ForEach(viewModel.arrayNumbers, id: \.self) { number in
                           VStack {
                               Button {
                                   viewModel.openNumberPicker(for: number)
                               } label: {
                                   VStack {
                                   Text("Hoja \(number + 1)")
                                       .foregroundStyle(Color(hex: "#000000"))
                                       .padding(.all, 6)
                                   }
                                   if viewModel.templateAnswers[number] == true {
                                       Image(systemName: "star.fill")
                                           .foregroundStyle(Color(hex: "#FFD700"))
                                           .font(.system(size: 20))
                                           .padding(.all, 6)
                                   }
                               }
                           }
                           .background(.white)
                           .cornerRadius(10)
                          
                        }

                    }
                    .padding(.top, 20)

                    Button {
                        viewModel.guess()
                    } label: {
                        Text("Adivinar")
                            .font(.system(size: 20))
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity, maxHeight: 50 )
                    }
                    .background(Color.blue)
                    .frame( maxWidth: size.width * 0.8, maxHeight: 50 )
                    .cornerRadius(10)
                    .padding(.top, 20)
                    .disabled(!viewModel.allAnswered)
                    .opacity(viewModel.allAnswered ? 1 : 0.5)
                }
                
                
            }
            .frame( maxWidth: size.width, maxHeight: size.height, alignment: .top )
            .safeAreaPadding(.top, 100)
            .padding(.all, 20)
            .ignoresSafeArea(.keyboard)
           
        }.ignoresSafeArea()
        .sheet(isPresented: $viewModel.isNumberPickerPresented, onDismiss: viewModel.closeNumberPicker) {
            NumberPickerSheet(
                numbers: viewModel.activeTemplate.map { viewModel.numbers(for: $0) } ?? [],
                onAnswer: viewModel.answer,
                onClose: viewModel.closeNumberPicker
            )
        }
        .alert(
            viewModel.guessedNumber.map { "¡Tu número es \($0)!" } ?? "Algo no cuadra",
            isPresented: $viewModel.isResultPresented
        ) {
            Button("OK") {}
            Button("Nuevo espectador") {
                viewModel.resetForNextSpectator()
            }
        } message: {
            if viewModel.guessedNumber == nil {
                Text("Revisa tus respuestas.")
            }
        }
    }
}

#Preview {
    IGuessYourNumberView()
}
