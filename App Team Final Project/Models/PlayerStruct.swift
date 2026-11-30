//
//  PlayerStruct.swift
//  App Team Final Project
//
//  Created by Z on 11/29/26.
//

struct Player: Codable, Identifiable {
    let id: Int
    let first_name: String
    let last_name: String
    let position: String
    let jersey_number: String?
    let team: NBATeam
    
}
