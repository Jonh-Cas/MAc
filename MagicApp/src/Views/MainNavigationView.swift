//
//  MainNavigationView.swift
//  MagicApp
//
//  Created by Jonathan Casillas on 25/05/25.
//

import SwiftUI

struct MainNavigationView: View {
    
    @EnvironmentObject var mainNavigationViewModel: MainNavigationViewModel
    
    var body: some View {
        NavigationStack( path: $mainNavigationViewModel.path ) {
            SplashView()
                .navigationDestination(for: Route.self) { route in
                    
                    switch route {
                        
                    case .splash:
                        SplashView()
                        
                    case .welcome:
                        WelcomeView()
                            .navigationBarBackButtonHidden()
                        
                    case .home:
                        HomeView()
                        
                    case .iGuessYourNumber:
                        IGuessYourNumberView()
                        
                    case .faceDetection:
                        FaceDetectionView()

                    case .blackJack:
                        BlackJackView()

                    }
                    
                }
        }
        
    }
}

#Preview {
    MainNavigationView()
}
