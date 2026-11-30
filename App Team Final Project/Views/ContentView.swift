import SwiftUI

struct ContentView: View {
    @State private var Players: [Player] = []

    @State private var welcomeViewHidden = false
    var body: some View {
        if welcomeViewHidden {
            Text("Main Screen!")
            VStack {
                ForEach(Players) { player in
                    PlayerCard(player: player)
                }
            }
        } else {
            WelcomeView(
                onUseDefault: {

                },
                onSearchPlayer: { playerName in
                    print("Recieved \(playerName)")
                    Task {
                        do {
                            var returnedData: Player? =
                            try await AlumniService.fetchPlayer(
                                    playerName: playerName
                                )

                            if let player = returnedData {
                                Players.append(player)
                                welcomeViewHidden = true
                            } else {
                                print("Data not good")
                            }
                        } catch {
                            print("Decode error: \(error)")
                        }
                       

                    }
                }
            )
        }

    }
}

#Preview {
    ContentView()
}
