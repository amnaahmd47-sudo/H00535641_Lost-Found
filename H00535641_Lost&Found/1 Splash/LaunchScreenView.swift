//
//  LaunchScreenView.swift
//  H00535641_Lost&Found
//
//

import SwiftUI

struct LaunchScreenView: View {
    // dark mode setting from Profile
    @AppStorage("isDarkMode") private var isDarkMode: Bool = false

    // name saved in Profile
    @AppStorage("userName") private var userName: String = ""

    // logo starts hidden then fades in
    @State private var showLogo: Bool = false

    var body: some View {
        ZStack {

            // background
            (isDarkMode ? Color.black : Color.white)
                .ignoresSafeArea()

            VStack(spacing: 12) {
                // circle behind the logo
                ZStack {
                    Circle()
                        .fill(Color.blue.opacity(0.15))
                        .frame(width: 170, height: 170)

                    // Logo image from Assets
                    Image("AppLogo")
                        .resizable()
                        .frame(width: 110, height: 110)
                        .cornerRadius(25)
                }
                .opacity(showLogo ? 1 : 0)

                // app name
                Text("Lost & Found")
                    .font(.system(size: 30, weight: .bold))
                    .foregroundColor(isDarkMode ? .white : .black)

                Text("HCT Sharjah Campus")
                    .font(.system(size: 15))
                    .foregroundColor(.gray)

                // welcome message if the user saved a name
                if !userName.isEmpty {
                    Text("Welcome back, \(userName)")
                        .font(.headline)
                        .foregroundColor(.blue)
                        .padding(.top, 8)
                }
            }
        }
        .onAppear {
            // fade in the logo
            withAnimation {
                showLogo = true
            }
        }
    }
}

#Preview {
    LaunchScreenView()
}
