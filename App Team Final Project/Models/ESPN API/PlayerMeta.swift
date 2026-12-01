//
//  PlayerMeta.swift
//  App Team Final Project
//
//  Created by Z on 11/30/26.
//

struct ESPNSearchResponse: Codable {
    let items: [ESPNSearchPlayer]?
}

struct ESPNSearchPlayer: Codable {
    let id: String
    let displayName: String
    let sport: String?
    let league: String?
    let image: ESPNPlayerImage?
}

struct ESPNPlayerImage: Codable {
    let `default`: String?
}
