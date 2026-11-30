//
//  PlayerCard.swift
//  App Team Final Project
//
//  Created by Z on 11/30/26.
//

import SwiftUI

struct PlayerCard: View {
    let player: Player?

    var body: some View {
        HStack() {
            ZStack {
                Color(.red)

                Image("caleb_placeholder")
                    .resizable()
                    .scaledToFill()
                    .clipShape(
                        RoundedRectangle(cornerRadius: 4, style: .continuous)
                    )
                    .offset(x: -35, y: 12)
            }
            .frame(maxWidth: 125, alignment: .leading)
            .clipped()
            
            Spacer()
            
            VStack(alignment: .leading) {
                HStack {
                    Text("NBA").font(.caption)

                    Spacer()

                    Text("#00").font(.caption)
                }
                
                Text("\(player?.first_name ?? "John") \(player?.last_name ?? "Doe")").font(.title).fontWeight(.bold)
                
                Text("\(player?.team.full_name ?? "Shanghai Sharks") / \(player?.position ?? "N/A")").font(.subheadline)
                
                Divider()
                
                HStack(spacing: 30) {
                    VStack {
                        Text("00.0").font(.title2)
                        Text("PPG").font(.caption)
                    }
                    
                    VStack {
                        Text("00.0").font(.title2)
                        Text("RPG").font(.caption)
                    }
                    
                    VStack {
                        Text("00.0").font(.title2)
                        Text("APG").font(.caption)
                    }
                }

            }
            .padding(.horizontal, 12)
        }
        .frame(height: 140)
        .background(.ultraThinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
        .glassEffect()
    }
}

#Preview {
   // PlayerCard()
}
