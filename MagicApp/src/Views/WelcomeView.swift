//
//  WelcomeView.swift
//  MagicApp
//
//  Created by Jonathan Casillas on 25/05/25.
//

import SwiftUI

struct WelcomeView: View {
    
    @EnvironmentObject var mainNavigationViewModel: MainNavigationViewModel
    
    var body: some View {
        ZStack {
            Image("background")
                .scaledToFit()
    
            VStack {
                Text("descWelcomeToMagic" )
                    .font(.largeTitle)
                    .foregroundColor(.white)
                
                Text("descSwiftUIMagic" )
                    .font(.title)
                    .foregroundColor(.white)
                
                Button {
                    mainNavigationViewModel.navigateTo(route: .home)
                } label: {
                    Text("wdStart" )
                        .font(.title)
                        .foregroundColor(.white)
                       
                  
                }
                .frame(width: 200, height: 50 )
                .background(.red)
                .cornerRadius(10)
                .padding(.top, 20)

            }
            .padding(.all, 20)
            .frame( maxWidth: .infinity, maxHeight: .infinity )

        }
        .padding()
    }
}

#Preview {
    WelcomeView()
}
