//
//  Item.swift
//  H00535641_Lost&Found
//
//

import Foundation
import SwiftData

// one lost or found post (SwiftData model)
@Model
class Item: Identifiable {
    var id: UUID
    var title: String
    var details: String
    var category: String
    var place: String
    var phone: String
    var isLost: Bool
    var isReturned: Bool
    var date: Date
    var keptAt: String = ""

    // location saved with the post (0 means no location)
    var latitude: Double = 0.0
    var longitude: Double = 0.0

    init(title: String, details: String, category: String, place: String, phone: String, isLost: Bool, date: Date) {
        self.id = UUID()
        self.title = title
        self.details = details
        self.category = category
        self.place = place
        self.phone = phone
        self.isLost = isLost
        self.isReturned = false
        self.date = date
    }

    // picture that matches the item type
    var icon: String {
        if category == "Wallets & Bags" {
            return "wallet.pass"
        } else if category == "Electronics" {
            return "headphones"
        } else if category == "Cards" {
            return "person.text.rectangle"
        } else if category == "Keys" {
            return "key"
        } else if category == "Bottles" {
            return "waterbottle"
        } else {
            return "shippingbox"
        }
    }
}
