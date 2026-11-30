//
//  MainTabView.swift
//  H00535641_Lost&Found
//
//

import SwiftUI
import SwiftData

struct MainTabView: View {
    var body: some View {
        // tab bar at the bottom of the screen
        TabView {
            // first tab: home list
            ContentView()
                .tabItem {
                    Image(systemName: "house")
                    Text("Home")
                }

            // second tab: campus map
            NavigationStack {
                CampusMapView()
            }
            .tabItem {
                Image(systemName: "map")
                Text("Map")
            }

            // third tab: add a new post
            AddItemView()
                .tabItem {
                    Image(systemName: "plus.circle")
                    Text("Add")
                }

            // fourth tab: profile and settings
            ProfileView()
                .tabItem {
                    Image(systemName: "person")
                    Text("Profile")
                }
        }
    }
}

#Preview {
    MainTabView()
        .modelContainer(for: Item.self)
}
