//
//  AddItemView.swift
//  H00535641_Lost&Found
//
//

import SwiftUI
import SwiftData

struct AddItemView: View {
    // database and close the sheet
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) var dismiss

    // finds the user's location
    let locationManager = LocationManager()
    @State private var latitude: Double = 0.0
    @State private var longitude: Double = 0.0

    // reminders on or off (from Profile)
    @AppStorage("remindersOn") private var remindersOn: Bool = true

    // user input
    @State private var type: String = "Lost"
    @State private var title: String = ""
    @State private var category: String = "Wallets & Bags"
    @State private var place: String = ""
    @State private var phone: String = ""
    @State private var details: String = ""
    @State private var date: Date = Date()
    @State private var keptAt: String = "With me"

    let types: [String] = ["Lost", "Found"]
    let categories: [String] = ["Wallets & Bags", "Electronics", "Cards", "Keys", "Bottles", "Other"]
    let places: [String] = ["With me", "Security Office", "Reception"]

    // alert
    @State private var showAlert: Bool = false
    @State private var alertTitle: String = ""
    @State private var alertMessage: String = ""

    var body: some View {
        NavigationStack {
            Form {
                // lost or found
                Section {
                    Picker("Type", selection: $type) {
                        ForEach(types, id: \.self) { type in
                            Text("I \(type.lowercased()) something")
                        }
                    }
                }

                // item info
                Section("Item") {
                    TextField("Title (e.g. Black Wallet)", text: $title)

                    Picker("Category", selection: $category) {
                        ForEach(categories, id: \.self) { category in
                            Text(category)
                        }
                    }

                    DatePicker(type == "Lost" ? "Date" : "Date Found", selection: $date, displayedComponents: .date)

                    TextField(type == "Lost" ? "Where did you lose it?" : "Where did you find it?", text: $place)

                    TextField("Phone (05XXXXXXXX)", text: $phone)
                        .keyboardType(.numberPad)
                }

                // only for found items
                if type == "Found" {
                    Section("Where is it now?") {
                        Picker("Kept at", selection: $keptAt) {
                            ForEach(places, id: \.self) { place in
                                Text(place)
                            }
                        }
                    }
                }

                // save the user's current location with the post
                Section("Location") {
                    Button {
                        useMyLocation()
                    } label: {
                        HStack {
                            Image(systemName: "location.fill")
                            Text("Use My Current Location")
                        }
                    }

                    if latitude != 0.0 {
                        Text("Location saved")
                            .foregroundColor(.green)
                    }
                }

                // description
                Section("Description") {
                    TextEditor(text: $details)
                        .frame(height: 100)
                }
            }
            .navigationTitle("New Post")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        // clear the fields and close
                        title = ""
                        place = ""
                        phone = ""
                        details = ""
                        latitude = 0.0
                        longitude = 0.0
                        dismiss()
                    }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        saveItem()
                    }
                    .disabled(title.isEmpty)
                }
            }
            .alert(isPresented: $showAlert) {
                Alert(title: Text(alertTitle), message: Text(alertMessage), dismissButton: .default(Text("OK")))
            }
            .onAppear {
                // ask for location permission
                locationManager.requestPermission()
            }
        }
    }

    // get the user's location and keep it for the post
    private func useMyLocation() {
        if let location = locationManager.currentLocation() {
            latitude = location.latitude
            longitude = location.longitude
        } else {
            alertTitle = "Location Not Found"
            alertMessage = "Please allow location access and try again."
            showAlert = true
        }
    }

    // check inputs then save (create)
    private func saveItem() {
        // required fields
        if title.isEmpty || place.isEmpty || phone.isEmpty {
            alertTitle = "Missing Information"
            alertMessage = "Please enter a title, place and phone number."
            showAlert = true
            return
        }

        // phone must be 10 digits (05XXXXXXXX)
        if phone.count != 10 {
            alertTitle = "Invalid Phone"
            alertMessage = "Phone number must be 10 digits, like 0501234567."
            showAlert = true
            return
        }

        // add to database
        let newItem = Item(title: title, details: details, category: category, place: place, phone: phone, isLost: type == "Lost", date: date)
        if type == "Found" {
            newItem.keptAt = keptAt
        }
        newItem.latitude = latitude
        newItem.longitude = longitude
        modelContext.insert(newItem)

        // reminders (10 seconds to test, use 86400 for one day)
        if remindersOn {
            if type == "Lost" {
                scheduleReminder(title: "Still looking for your \(title)?",
                                 body: "Check the Security Office or Reception.",
                                 seconds: 10)
            } else if keptAt == "With me" {
                scheduleReminder(title: "Don't forget the \(title)",
                                 body: "Hand it to the Security Office so the owner can find it.",
                                 seconds: 10)
            }
        }

        // success message
        alertTitle = "Post Saved"
        alertMessage = "Your post has been saved."
        showAlert = true

        // clear the fields
        title = ""
        place = ""
        phone = ""
        details = ""
        latitude = 0.0
        longitude = 0.0
    }
}

#Preview {
    AddItemView()
        .modelContainer(for: Item.self)
}
