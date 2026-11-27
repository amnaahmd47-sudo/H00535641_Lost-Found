//
//  Notifications.swift
//  H00535641_Lost&Found
//
//

import Foundation
import UserNotifications

// ask the user to allow notifications
func requestNotificationPermission() {
    UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .badge, .sound]) { success, error in
        if success {
            print("Notification permission: granted.")
        } else if let error = error {
            print(error.localizedDescription)
        }
    }
}

// schedule a local notification after some seconds
func scheduleReminder(title: String, body: String, seconds: Double) {
    // what the notification says
    let content = UNMutableNotificationContent()
    content.title = title
    content.body = body
    content.sound = UNNotificationSound.default

    // when it shows
    let trigger = UNTimeIntervalNotificationTrigger(timeInterval: seconds, repeats: false)

    // add it to the notification center
    let request = UNNotificationRequest(identifier: UUID().uuidString, content: content, trigger: trigger)
    UNUserNotificationCenter.current().add(request)
}
