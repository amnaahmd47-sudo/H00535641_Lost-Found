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
                    .pickerStyle(SegmentedPickerStyle())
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
                        dismiss()
                    }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        saveItem()
                    }
                }
            }
            .alert(isPresented: $showAlert) {
                Alert(title: Text("Missing Information"), message: Text(alertMessage), dismissButton: .default(Text("OK")))
            }
        }
    }

    // check inputs then save (create)
    private func saveItem() {
        // required fields
        if title.isEmpty || place.isEmpty || phone.isEmpty {
            alertMessage = "Please enter a title, place and phone number."
            showAlert = true
            return
        }

        // phone must be 10 digits and start with 05
        if phone.count != 10 || !phone.hasPrefix("05") {
            alertMessage = "Phone must be 10 digits and start with 05."
            showAlert = true
            return
        }

        // add to database
        let newItem = Item(title: title, details: details, category: category, place: place, phone: phone, isLost: type == "Lost", date: date)
        if type == "Found" {
            newItem.keptAt = keptAt
        }
        modelContext.insert(newItem)

        // close the sheet
        dismiss()
    }
}

#Preview {
    AddItemView()
        .modelContainer(for: Item.self, inMemory: true)
}
