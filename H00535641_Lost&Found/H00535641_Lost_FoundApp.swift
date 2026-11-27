//
//  H00535641_Lost_FoundApp.swift
//  H00535641_Lost&Found
//
//

import SwiftUI
import SwiftData
import UserNotifications

@main
struct H00535641_Lost_FoundApp: App {
    // hold a reference to the delegate
    let notificationDelegate = NotificationDelegate()

    init() {
        // set the delegate on app launch
        UNUserNotificationCenter.current().delegate = notificationDelegate
    }

    var body: some Scene {
        WindowGroup {
            RootView()
        }
        // database for posts
        .modelContainer(for: Item.self)
    }
}
