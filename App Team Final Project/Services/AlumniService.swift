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
    static let api_key = "hidden"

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

        //Components copied from AI because I was getting weird no-responses unless I only searched by one name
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

        request.setValue(api_key, forHTTPHeaderField: "Authorization")

        let (data, _) = try await URLSession.shared.data(for: request)

        print(String(data: data, encoding: .utf8) ?? "Invalid utf-8")

        let decoded = try JSONDecoder().decode(PlayerUnwrap.self, from: data)

        //To get around API not taking full names, have to sort through all matching last names for the correct first name

        return decoded.data.first { player in
            player.first_name.lowercased() == firstPart
                && player.last_name.lowercased() == lastPart
        }

    }
}
