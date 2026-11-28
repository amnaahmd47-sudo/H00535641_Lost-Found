//
//  RootView.swift
//  H00535641_Lost&Found
//
//

import SwiftUI
import SwiftData

struct RootView: View {
    // show launch screen first
    @State private var showLaunchScreen: Bool = true

    // saved login info
    @AppStorage("isLoggedIn") private var isLoggedIn: Bool = false
    @AppStorage("rememberMe") private var rememberMe: Bool = true
    @AppStorage("isDarkMode") private var isDarkMode: Bool = false

    var body: some View {
        ZStack {
            // pick which screen to show
            if showLaunchScreen {
                LaunchScreenView()
            } else if isLoggedIn {
                MainTabView()
            } else {
                LoginView()
            }
        }
        // dark or light mode for the whole app
        .preferredColorScheme(isDarkMode ? .dark : .light)
        .onAppear {
            // ask to allow notifications
            requestNotificationPermission()
        }
        .task {
            // log out if remember me is off
            if !rememberMe {
                isLoggedIn = false
            }

            // wait 2.5 seconds then hide launch screen
            try? await Task.sleep(for: .seconds(2.5))
            withAnimation {
                showLaunchScreen = false
            }
        }
    }
}

#Preview {
    RootView()
        .modelContainer(for: Item.self)
}
