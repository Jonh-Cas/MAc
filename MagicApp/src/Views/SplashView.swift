//
//  File.swift
//  MagicApp
//
//  Created by Jonathan Casillas on 25/05/25.
//

import SwiftUI


struct SplashView: View {
    
    @EnvironmentObject var mainNavigationView: MainNavigationViewModel
   
    var body: some View {
        ZStack {
            Image("background")
                .scaledToFit()
    
            VStack {
                Text("Magic App")
                    .font(.largeTitle)
                    .foregroundColor(.white)
            }
            .onAppear{
                DispatchQueue.main.asyncAfter(deadline: .now() + 2 ){
                    mainNavigationView.navigateTo(route: .welcome)
                }
            }
        }
        .padding()
       
        
    }
    
}
