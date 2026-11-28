//
//  EditItemView.swift
//  H00535641_Lost&Found
//
//

import SwiftUI
import SwiftData

struct EditItemView: View {
    // the post we are editing
    let item: Item

    // close the sheet
    @Environment(\.dismiss) var dismiss

    // user input (filled from the item when the page opens)
    @State private var title: String = ""
    @State private var category: String = ""
    @State private var place: String = ""
    @State private var phone: String = ""
    @State private var details: String = ""
    @State private var keptAt: String = ""

    let categories: [String] = ["Wallets & Bags", "Electronics", "Cards", "Keys", "Bottles", "Other"]
    let places: [String] = ["With me", "Security Office", "Reception"]

    // alert
    @State private var showAlert: Bool = false
    @State private var alertTitle: String = ""
    @State private var alertMessage: String = ""

    var body: some View {
        NavigationStack {
            Form {
                // item info
                Section("Item") {
                    TextField("Title", text: $title)

                    Picker("Category", selection: $category) {
                        ForEach(categories, id: \.self) { category in
                            Text(category)
                        }
                    }

                    TextField("Place", text: $place)

                    TextField("Phone (05XXXXXXXX)", text: $phone)
                        .keyboardType(.numberPad)
                }

                // only for found items
                if !item.isLost {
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
            .navigationTitle("Edit Post")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        saveChanges()
                    }
                    .disabled(title.isEmpty)
                }
            }
            .alert(isPresented: $showAlert) {
                Alert(title: Text(alertTitle), message: Text(alertMessage), dismissButton: .default(Text("OK")))
            }
            .onAppear {
                // fill the fields with the saved values
                title = item.title
                category = item.category
                place = item.place
                phone = item.phone
                details = item.details
                keptAt = item.keptAt.isEmpty ? "With me" : item.keptAt
            }
        }
    }

    // check inputs then save the changes (update)
    private func saveChanges() {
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

        // update the item in the database
        item.title = title
        item.category = category
        item.place = place
        item.phone = phone
        item.details = details
        if !item.isLost {
            item.keptAt = keptAt
        }

        // close the sheet
        dismiss()
    }
}
