import SwiftUI

struct ContentView: View {
    @State private var Players: [Player] = []

    @State private var welcomeViewHidden = false
    
    func addPlayer(playerName: String) -> Void {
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
    
    var body: some View {
        if welcomeViewHidden {
            AppView(Players: $Players, onSubmit: { searchString in
                addPlayer(playerName: searchString)
            })
        } else {
            WelcomeView(
                onUseDefault: {
                    Task {
                        print("Importing default ")
                        for playerName in DefaultPlayerNames {
                            print("Importing \(playerName)")
                            addPlayer(playerName: playerName)
                        }
                    }
                },
                onSearchPlayer: { playerName in
                    print("Recieved \(playerName)")
                    addPlayer(playerName: playerName)
                }
            )
        }

    }
}

#Preview {
    ContentView()
}
