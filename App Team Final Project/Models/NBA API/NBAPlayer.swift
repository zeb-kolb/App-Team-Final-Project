//
//  NBAPlayer.swift
//  App Team Final Project
//
//  Created by Z on 11/30/26.
//

struct PlayerRecord: Codable, Hashable {
    let id: Int
    let lastName: String?
    let firstName: String?
    let fullName: String?
    let isActive: Bool?
}

struct PlayerDatabase: Codable {
    let nbaPlayers: [PlayerRecord]

    enum CodingKeys: String, CodingKey {
        case nbaPlayers = "playerIdMap"
    }
}
