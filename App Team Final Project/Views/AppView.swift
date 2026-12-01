//
//  PlayersView.swift
//  App Team Final Project
//
//  Created by Z on 11/30/26.
//

import SwiftUI



struct AppView: View {
    @Binding var Players: [Player]
    
    let onSubmit: (String) -> Void
    
    @State var addingPlayer: Bool = false
    
    enum AppTab: Hashable {
        case active
        case inactive
        case incoming
        case add
    }
    
    @State private var selectedTab: AppTab = .active
    @State private var previousTab: AppTab = .active
    
    var body: some View {
        TabView(selection: $selectedTab) {
            Tab("Players", systemImage: "basketball", value: .active) {
                PlayersView(Players: $Players, addingPlayer: $addingPlayer)
            }
            Tab("Inactive", systemImage: "circle", value: .inactive) {
                
            }
            Tab("Incoming", systemImage: "triangle", value: .incoming) {
                
            }
            
            Tab("Add", systemImage: "plus", value: .add , role:
                    .prominent){
                SearchView(onSubmit: onSubmit)
            }
        }
        .onChange(of: selectedTab) { oldValue, newValue in
                    if newValue == .add {
                        selectedTab = previousTab
                        addingPlayer = true
                    } else {
                        previousTab = newValue
                    }
                }
        .sheet(isPresented: $addingPlayer) {
            SearchView(onSubmit: onSubmit).presentationDetents([.fraction(0.8), .large])
        }
    }
}

#Preview {
    //AppView()
}
