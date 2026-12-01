// The first view seen when opening app
//  WelcomeView.swift
//  App Team Final Project
//
//  Created by Z on 11/29/26.
//

import SwiftUI

struct WelcomeView: View {
    @State private var isShowingSearch: Bool = false
    
    
    let onUseDefault: () -> Void
    let onSearchPlayer: (String) -> Void
    
    var body: some View {
        ZStack {
            Image("HeroBackground")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
            
            VStack {
                Spacer()
                Image("UNCLogo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 120, height: 90)
                
                VStack {
                    Text("UNC Tracker")
                        .font(.system(size: 22, weight: .semibold))
                    
                    Text("See how your favorite UNC Basketball alumni are doing in the NBA")
                        .multilineTextAlignment(.center)
                        
                }
                .padding(.horizontal, 32)
                
            Spacer()
            VStack {
                Capsule_Button(label: "Search for a player", tint: .clear, action: {
                    isShowingSearch = true
                })
                    
                Capsule_Button(
                    label: "Use default selection",
                    tint: .accent,
                    action: {
                        onUseDefault()
                })
                }
            .padding(.horizontal, 32)
            }
            
            
        }
        .sheet(isPresented: $isShowingSearch) {
                    SearchView(onSubmit: onSearchPlayer)
                .presentationDetents([.fraction(0.8), .large])
                }
    }
}

#Preview {
    
    
}
