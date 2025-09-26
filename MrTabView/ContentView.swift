//
//  ContentView.swift
//  MrTabView
//
//  Created by EDGARDO AGNO on 26/09/2025.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            MatchesView (text: "Sports")
                .tabItem {
                    Label("Sports", systemImage: "soccerball")
                }
            MatchesView (text: "Esports")
                .tabItem {
                    Label("Esports", systemImage: "gamecontroller")
                }
        }
    }
}

#Preview {
    ContentView()
}

struct MatchesView: View {

    let text: String
    @State private var isAppeared = false
    @Environment(\.scenePhase) var scenePhase
        
    var body: some View {
        Text(text)
            .task {
                print(".task")
            }
            .onChange(of: scenePhase) { newPhase in
                print("newPhase = \(isAppeared) \(text) \(newPhase)")
            }
            .onAppear {
                isAppeared = true
            }
            .onDisappear {
                isAppeared = false
            }

    }
}
