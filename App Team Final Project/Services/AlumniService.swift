//  Returns a Player Struct from API when given a full name as a string
//  AlumniService.swift
//  App Team Final Project
//
//  Created by Z on 11/29/26.
//

import Foundation

private struct PlayerUnwrap: Codable {
    let data: [Player]
}

class AlumniService {

    static func fetchPlayer(playerName: String) async throws -> Player? {
        let parts =
            playerName
            .trimmingCharacters(in: .whitespacesAndNewlines)
            .lowercased()
            .split(separator: " ", omittingEmptySubsequences: true)

        guard let firstPart = parts.first,
            let lastPart = parts.last,
            parts.count >= 2
        else {
            return nil
        }

        //Components stuff copied from AI because I was getting weird no-responses unless I only searched by one name
        var components = URLComponents(
            string: "https://api.balldontlie.io/v1/players"
        )
        components?.queryItems = [
            URLQueryItem(name: "search", value: String(lastPart))
        ]

        guard let url = components?.url else {
            throw URLError(.badURL)

        }

        var request = URLRequest(url: url)

        request.setValue(Secrets.api_key, forHTTPHeaderField: "Authorization")

        let (data, _) = try await URLSession.shared.data(for: request)

        print(String(data: data, encoding: .utf8) ?? "Invalid utf-8")

        let decoded = try JSONDecoder().decode(PlayerUnwrap.self, from: data)

        //To get around API not taking full names, have to sort through all matching last names for the correct first name

        return decoded.data.first { player in
            player.first_name.lowercased() == firstPart
                && player.last_name.lowercased() == lastPart
        }

    }
    
    //NBA.com (for headshots)
    static func loadPlayersFromMap() -> PlayerDatabase? {
        print("Loading players from ID map")
        guard
            let url = Bundle.main.url(
                forResource: "players",
                withExtension: "json"
            ),
            let data = try? Data(contentsOf: url)
        else {
            print("No map data")
            return nil
        }
        return try? JSONDecoder().decode(PlayerDatabase.self, from: data)
    }

    static func getPlayerID(playerName: String) -> Int? {
        let PlayerMap = loadPlayersFromMap()

        guard let PlayerMap else {
            print("Issue decoding playermap")
            return nil
        }
        
        print("Iterating players for \(playerName)")
        return PlayerMap.nbaPlayers.first { player in
            player.fullName?.lowercased() == playerName.lowercased()
        }?.id
    }

    static func getHeadshot(playerName: String) -> String {
        let playerId = getPlayerID(playerName: playerName) ?? 0
        print("Player ID: " + String(playerId))
        return
            "https://cdn.nba.com/headshots/nba/latest/260x190/\(String(playerId)).png"
    }
    
    //ESPN.com (for stats)
    
    static func getESPNID(playerName: String) async throws -> String? {
        var components = URLComponents(string: "https://site.web.api.espn.com/apis/common/v3/search")
        
        components?.queryItems = [
            URLQueryItem(name: "query", value: String(playerName)),
            URLQueryItem(name: "limit", value: "5"),
            URLQueryItem(name: "type", value: "player")
        ]
        
        guard let url = components?.url else {
            throw URLError(.badURL)

        }
        var request = URLRequest(url: url)

        let (data, _) = try await URLSession.shared.data(for: request)

        print(String(data: data, encoding: .utf8) ?? "Invalid utf-8")

        let decoded = try JSONDecoder().decode(ESPNSearchResponse.self, from: data)
        
        //Gemini
        guard let player = decoded.items?.first(where: {
            $0.sport == "basketball" && $0.league == "nba"
        }) else {
            return nil
        }
        
        return String(player.id)
    }
    
    static func getESPNStats(playerName: String) async throws -> PlayerPerGameStats? {
        let playerID = try await self.getESPNID(playerName: playerName)
        
        print("Recieved player id \(String(describing: playerID)) for \(playerName)")
        guard let overviewURL = URL(string: "https://site.web.api.espn.com/apis/common/v3/sports/basketball/nba/athletes/\(playerID ?? "0")/overview") else {
            print("Bad url")
            throw URLError(.badURL)
        }
        
        var request = URLRequest(url: overviewURL)
        
        let (data, _) = try await URLSession.shared.data(for: request)

        let decoded_overview = try JSONDecoder().decode(ESPNAthleteOverview.self, from: data)
        
        
        //Conversion stuff taken from gemini
        guard let statsBlock = decoded_overview.statistics,
                  let currentSplit = statsBlock.splits.first,
                  let ptsIdx = statsBlock.names.firstIndex(of: "avgPoints"),
                  let rebIdx = statsBlock.names.firstIndex(of: "avgRebounds"),
                  let astIdx = statsBlock.names.firstIndex(of: "avgAssists"),
                  currentSplit.stats.indices.contains(ptsIdx),
                  currentSplit.stats.indices.contains(rebIdx),
                  currentSplit.stats.indices.contains(astIdx) else {
            print("Error decoding stats block")
                return nil
            }
            
        print("Returning per game stats")
            return PlayerPerGameStats(
                ppg: currentSplit.stats[ptsIdx],
                rpg: currentSplit.stats[rebIdx],
                apg: currentSplit.stats[astIdx]
            )
        
    }
    

}
