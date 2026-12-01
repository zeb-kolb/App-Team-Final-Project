//
//  PlayerCard.swift
//  App Team Final Project
//
//  Created by Z on 11/30/26.
//

import Foundation
import SwiftUI

struct PlayerCard: View {
    let player: Player?

    @State private var headshotURL =
        "https://cdn.nba.com/headshots/nba/latest/260x190/0.png"

    @State private var playerStats: PlayerPerGameStats?

    var body: some View {
        let playerName =
            (player?.first_name ?? "John") + " " + (player?.last_name ?? "Doe")
        let headshotColor =
            nbaTeamColors[player?.team.full_name ?? ""]?.primary ?? .white
        HStack {
            ZStack {
                Color(headshotColor)

                AsyncImage(url: URL(string: headshotURL)) {
                    image in
                    image.resizable()
                        .scaledToFill()
                        .clipped()
                } placeholder: {
                    Image("headshot_placeholder")
                        .resizable()
                        .scaledToFit()
                }
                .clipped()
                .clipShape(
                    RoundedRectangle(cornerRadius: 4, style: .continuous)
                )
                .offset(x: -35, y: 12)
            }
            .frame(maxWidth: 125, alignment: .leading)
            .clipped()
            .task {
                do {
                    print("Fetching headshot for \(playerName)")
                    var returnedData: String? =
                        AlumniService.getHeadshot(
                            playerName: playerName
                        )

                    if let headshotString = returnedData {
                        headshotURL =
                            returnedData
                            ?? "https://cdn.nba.com/headshots/nba/latest/260x190/0.png"
                    } else {
                        throw URLError(.badURL)
                    }
                } catch {
                    print("Decode error: \(error)")
                }

            }

            Spacer()

            VStack(alignment: .leading) {
                HStack {
                    Text("NBA").font(.caption)

                    Spacer()

                    Text(player?.jersey_number ?? "#00").font(.caption)
                }

                Text(
                    "\(player?.first_name ?? "John") \(player?.last_name ?? "Doe")"
                ).font(.title).fontWeight(.bold)

                Text(
                    "\(player?.team.full_name ?? "Shanghai Sharks") / \(player?.position ?? "N/A")"
                ).font(.subheadline)

                Divider()

                HStack(spacing: 30) {
                    VStack {
                        Text(playerStats?.ppg ?? "00.0").font(.title2)
                        Text("PPG").font(.caption)
                    }

                    VStack {
                        Text(playerStats?.rpg ?? "00.0").font(.title2)
                        Text("RPG").font(.caption)
                    }

                    VStack {
                        Text(playerStats?.apg ?? "00.0").font(.title2)
                        Text("APG").font(.caption)
                    }
                }.task {
                    do {
                        playerStats = try await AlumniService.getESPNStats(
                            playerName: playerName
                        )
                    } catch {
                        print("Failed to fetch stats:", error)
                    }
                }

            }
            .padding(.horizontal, 12)
        }
        .clipped()
        .frame(height: 140)
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
    }
}

#Preview {
    // PlayerCard()
}
