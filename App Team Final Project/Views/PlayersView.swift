//
//  PlayersView.swift
//  App Team Final Project
//
//  Created by Z on 11/30/26.
//

import SwiftUI

struct PlayersView: View {
    @Binding var Players: [Player]
    
    @Binding var addingPlayer: Bool
    var body: some View {
        VStack(alignment: .leading) {
            HStack {
                Text("Active Players").font(.system(size: 32, weight: .bold))
                    .multilineTextAlignment(.leading)
                
            }.toolbar {
                ToolbarItem {
                    Button("Info", systemImage: "info") {
                    }
                   }
            }
            
            
            
            ScrollView {
                VStack(alignment: .leading) {
                    ForEach(Players) { player in
                        PlayerCard(player: player)
                    }
                    
                    Spacer()
                }
                
            }
        }
        .padding(15)
    }
}

#Preview {
   // PlayersView()
}
