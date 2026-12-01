//
//  TeamColors.swift
//  App Team Final Project
//
//  Created by Z on 11/30/26.
// Generated with Gemini

import SwiftUI

struct TeamColorPalette {
    let primary: Color
    let secondary: Color
}

let nbaTeamColors: [String: TeamColorPalette] = [
    "Atlanta Hawks": TeamColorPalette(primary: Color(hex: "#E03A3E"), secondary: Color(hex: "#C1D32F")),
    "Boston Celtics": TeamColorPalette(primary: Color(hex: "#007A33"), secondary: Color(hex: "#BA9653")),
    "Brooklyn Nets": TeamColorPalette(primary: Color(hex: "#000000"), secondary: Color(hex: "#FFFFFF")),
    "Charlotte Hornets": TeamColorPalette(primary: Color(hex: "#1D1160"), secondary: Color(hex: "#00788C")),
    "Chicago Bulls": TeamColorPalette(primary: Color(hex: "#CE1141"), secondary: Color(hex: "#000000")),
    "Cleveland Cavaliers": TeamColorPalette(primary: Color(hex: "#860038"), secondary: Color(hex: "#041E42")),
    "Dallas Mavericks": TeamColorPalette(primary: Color(hex: "#00538C"), secondary: Color(hex: "#002B5E")),
    "Denver Nuggets": TeamColorPalette(primary: Color(hex: "#0E2240"), secondary: Color(hex: "#FEC524")),
    "Detroit Pistons": TeamColorPalette(primary: Color(hex: "#C8102E"), secondary: Color(hex: "#1D42BA")),
    "Golden State Warriors": TeamColorPalette(primary: Color(hex: "#1D428A"), secondary: Color(hex: "#FFC72C")),
    "Houston Rockets": TeamColorPalette(primary: Color(hex: "#CE1141"), secondary: Color(hex: "#000000")),
    "Indiana Pacers": TeamColorPalette(primary: Color(hex: "#002D62"), secondary: Color(hex: "#FDBB30")),
    "LA Clippers": TeamColorPalette(primary: Color(hex: "#C8102E"), secondary: Color(hex: "#1D428A")),
    "Los Angeles Lakers": TeamColorPalette(primary: Color(hex: "#552583"), secondary: Color(hex: "#FDB927")),
    "Memphis Grizzlies": TeamColorPalette(primary: Color(hex: "#5D76A9"), secondary: Color(hex: "#12173F")),
    "Miami Heat": TeamColorPalette(primary: Color(hex: "#98002E"), secondary: Color(hex: "#F9A01B")),
    "Milwaukee Bucks": TeamColorPalette(primary: Color(hex: "#00471B"), secondary: Color(hex: "#EEE1C6")),
    "Minnesota Timberwolves": TeamColorPalette(primary: Color(hex: "#0C2340"), secondary: Color(hex: "#236192")),
    "New Orleans Pelicans": TeamColorPalette(primary: Color(hex: "#0C2340"), secondary: Color(hex: "#C8102E")),
    "New York Knicks": TeamColorPalette(primary: Color(hex: "#006BB6"), secondary: Color(hex: "#F58426")),
    "Oklahoma City Thunder": TeamColorPalette(primary: Color(hex: "#007AC1"), secondary: Color(hex: "#EF3B24")),
    "Orlando Magic": TeamColorPalette(primary: Color(hex: "#0077C0"), secondary: Color(hex: "#C4CED4")),
    "Philadelphia 76ers": TeamColorPalette(primary: Color(hex: "#006BB6"), secondary: Color(hex: "#ED174C")),
    "Phoenix Suns": TeamColorPalette(primary: Color(hex: "#1D1160"), secondary: Color(hex: "#E56020")),
    "Portland Trail Blazers": TeamColorPalette(primary: Color(hex: "#E03A3E"), secondary: Color(hex: "#000000")),
    "Sacramento Kings": TeamColorPalette(primary: Color(hex: "#5A2D81"), secondary: Color(hex: "#63727A")),
    "San Antonio Spurs": TeamColorPalette(primary: Color(hex: "#C4CED4"), secondary: Color(hex: "#000000")),
    "Toronto Raptors": TeamColorPalette(primary: Color(hex: "#CE1141"), secondary: Color(hex: "#000000")),
    "Utah Jazz": TeamColorPalette(primary: Color(hex: "#3E1175"), secondary: Color(hex: "#000000")),
    "Washington Wizards": TeamColorPalette(primary: Color(hex: "#002B5C"), secondary: Color(hex: "#E31837"))
]

// MARK: - Hex Color Extension
extension Color {
    init(hex: String) {
        let cleaned = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: cleaned).scanHexInt64(&int)

        let r = Double((int >> 16) & 0xFF) / 255.0
        let g = Double((int >> 8) & 0xFF) / 255.0
        let b = Double(int & 0xFF) / 255.0

        self.init(red: r, green: g, blue: b)
    }
}
