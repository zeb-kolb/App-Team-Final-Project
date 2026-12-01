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

    enum PlayerSortOption: String, CaseIterable, Identifiable {
        case ppg = "Points Per Game"
        case rpg = "Rebounds Per Game"
        case apg = "Assists Per Game"

        var id: String { rawValue }
    }

    @State private var sortOption: PlayerSortOption = .ppg

    @State private var statsByPlayerName: [String: PlayerPerGameStats] = [:]

    private func playerFullName(_ player: Player) -> String {
        "\(player.first_name) \(player.last_name)"
    }

    private func statNumber(_ value: String?) -> Double {
        guard let value else { return 0 }
        return Double(value.trimmingCharacters(in: .whitespaces)) ?? 0
    }

    private var sortedPlayers: [Player] {
        Players.sorted(by: { first, second in
            let firstStats = statsByPlayerName[playerFullName(first)]
            let secondStats = statsByPlayerName[playerFullName(second)]

            switch sortOption {
            case .ppg:
                return statNumber(firstStats?.ppg) > statNumber(secondStats?.ppg)
            case .rpg:
                return statNumber(firstStats?.rpg) > statNumber(secondStats?.rpg)
            case .apg:
                return statNumber(firstStats?.apg) > statNumber(secondStats?.apg)
            }
        })
    }

    var body: some View {
        NavigationStack {
            VStack(alignment: .leading) {
                ScrollView {
                    VStack(alignment: .leading) {
                        ForEach(sortedPlayers) { player in
                            PlayerCard(player: player)
                        }

                        Spacer()
                    }
                }
                .task(id: Players.count) {
                    for player in Players {
                        let name = playerFullName(player)
                        do {
                            statsByPlayerName[name] = try await AlumniService.getESPNStats(
                                playerName: name
                            )
                        } catch {
                            print("PlayersView stats fetch failed for \(name):", error)
                        }
                    }
                }
            }
            .padding(15)
            .navigationTitle("Active Players")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Menu {
                        ForEach(PlayerSortOption.allCases) { option in
                            Button {
                                withAnimation {
                                    sortOption = option
                                }
                            } label: {
                                if sortOption == option {
                                    Label(
                                        option.rawValue,
                                        systemImage: "checkmark"
                                    )
                                } else {
                                    Text(option.rawValue)
                                }
                            }
                        }
                    } label: {
                        Image(systemName: "arrow.up.arrow.down")
                            .font(.system(size: 16, weight: .semibold))
                            .frame(width: 36, height: 36)
                            .background(Color(.systemGray6))
                            .clipShape(Circle())
                    }
                }
            }
        }
    }
}

#Preview {
    // PlayersView()
}
