//
//  Notifications.swift
//  H00535641_Lost&Found
//
//

import Foundation
import UserNotifications

// ask the user to allow notifications
func requestNotificationPermission() {
    UNUserNotificationCenter.current().requestAuthorization(
        options: [.alert, .badge, .sound] // what kind of notifications to allow
    ) { granted, error in
        if granted {
            print("Permission granted")
        } else {
            print("Permission denied")
        }
        // save the answer in UserDefaults so Profile can show it
        UserDefaults.standard.set(granted, forKey: "notificationsAllowed")
    }
}

// schedule a local notification after some seconds
func scheduleReminder(title: String, body: String, seconds: Double) {
    // what the notification says
    let content = UNMutableNotificationContent()
    content.title = title
    content.body = body
    content.sound = .default

    // when it shows
    let trigger = UNTimeIntervalNotificationTrigger(timeInterval: seconds, repeats: false)

    // add it to the notification center
    let request = UNNotificationRequest(identifier: UUID().uuidString, content: content, trigger: trigger)
    UNUserNotificationCenter.current().add(request)
}

// shows the notification even when the app is open
class NotificationDelegate: NSObject, UNUserNotificationCenterDelegate {
    // called when a notification arrives while the app is in the foreground
    func userNotificationCenter(_ center: UNUserNotificationCenter, willPresent notification: UNNotification, withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void) {
        // show banner, play sound and update badge even if the app is open
        completionHandler([.banner, .sound, .badge])
    }
}
