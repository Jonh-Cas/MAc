//
//  HomeView.swift
//  MagicApp
//
//  Created by Jonathan Casillas on 25/05/25.
//

import SwiftUI

struct HomeView: View {
    
    let size = FrameSize()
    let homeButtons: [HomeButtonStyle] = [
        HomeButtonStyle(color: "#F62A00", text: "descMindNumber".localized, icon: "brain.fill", route: .iGuessYourNumber),
        HomeButtonStyle(color: "#00293C", text: "wdPoker".localized, icon: "suit.diamond.fill", route: .home),
        HomeButtonStyle(color: "#F62A00", text: "descFacedetection".localized, icon: "face.dashed", route: .faceDetection)
    ]
    @EnvironmentObject var mainNavigationViewModel: MainNavigationViewModel
    @State var isRunning = false
    @State var secondsRemaining: Int = 59
    
    var body: some View {
        ZStack {
            
            Image("background")
                .scaledToFit()
            
            VStack( spacing: 0 ) {
                
                Text("descMagicApp")
                    .font(.largeTitle)
                    .foregroundColor(.white)
                
                VStack( spacing: 0 ) {
                    
                    Text("descSelectOption")
                        .font(.largeTitle)
                        .foregroundColor(.white)
                    
                }
                .padding(.bottom, 20)
                
                VStack {
                    ForEach( homeButtons ) { item in
                        Button{
                            mainNavigationViewModel.navigateTo(route: item.route)
                        } label: {
                            Label(item.text, systemImage: item.icon ?? "" )
                                .foregroundStyle(.white)
                        }
                        .frame(
                            width: size.width * 0.8,
                            height: size.height * 0.07
                        )
                        .background(Color(hex: item.color))
                        .cornerRadius(10)
                    }
                }
                
                TimerView(totalSeconds: 120)
                
            }
            .safeAreaPadding(.top, size.height * 0.05)
            .frame(
                maxWidth: .infinity,
                maxHeight: size.height,
                alignment: .top)
        }
        .edgesIgnoringSafeArea(.all)
    }
}

#Preview {
    HomeView()
}
