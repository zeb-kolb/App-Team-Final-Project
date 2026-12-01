//
//  PlayerStats.swift
//  App Team Final Project
//
//  Created by Z on 11/30/26.
//

struct ESPNAthleteOverview: Codable {
    let statistics: ESPNPlayerStatistics?
}

struct ESPNPlayerStatistics: Codable {
    let names: [String]
    let splits: [ESPNStatSplit]
}

struct ESPNStatSplit: Codable {
    let displayName: String
    let stats: [String]
}

struct PlayerPerGameStats {
    let ppg: String
    let rpg: String
    let apg: String
}
