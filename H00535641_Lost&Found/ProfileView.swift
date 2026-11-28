//
//  ProfileView.swift
//  H00535641_Lost&Found
//
//

import SwiftUI
import SwiftData

struct ProfileView: View {
    // saved data (AppStorage)
    @AppStorage("userEmail") private var userEmail: String = ""
    @AppStorage("isLoggedIn") private var isLoggedIn: Bool = false
    @AppStorage("isDarkMode") private var isDarkMode: Bool = false
    @AppStorage("userName") private var userName: String = ""
    @AppStorage("userPhone") private var userPhone: String = ""
    @AppStorage("remindersOn") private var remindersOn: Bool = true
    @AppStorage("showReturned") private var showReturned: Bool = true
    @AppStorage("notificationsAllowed") private var notificationsAllowed: Bool = true

    // user input
    @State private var name: String = ""
    @State private var phone: String = ""

    // alert
    @State private var showAlert: Bool = false
    @State private var alertTitle: String = ""
    @State private var alertMessage: String = ""

    // all saved posts
    @Query private var items: [Item]

    // SwiftData filters the posts for each count
    @Query(filter: #Predicate<Item> { item in item.isLost }) private var lostItems: [Item]
    @Query(filter: #Predicate<Item> { item in !item.isLost }) private var foundItems: [Item]
    @Query(filter: #Predicate<Item> { item in item.isReturned }) private var returnedItems: [Item]

    var body: some View {
        NavigationStack {
            Form {
                // student info
                Section("Account") {
                    HStack {
                        Image(systemName: "person.circle.fill")
                            .font(.system(size: 40))
                            .foregroundColor(.blue)
                        VStack(alignment: .leading) {
                            Text(userName.isEmpty ? "Your Name" : userName)
                                .font(.headline)
                            Text(userEmail)
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                    }
                }

                // name and phone
                Section("My Details") {
                    TextField("Your name", text: $name)
                    TextField("Phone (05XXXXXXXX)", text: $phone)
                        .keyboardType(.numberPad)
                }

                // numbers of posts
                Section("Posts") {
                    Text("My posts: \(items.count)")
                    Text("Lost items: \(lostItems.count)")
                    Text("Found items: \(foundItems.count)")
                    Text("Returned items: \(returnedItems.count)")
                }

                // app settings
                Section("Settings") {
                    Toggle("Reminders", isOn: $remindersOn)

                    // message if the user did not allow notifications
                    if !notificationsAllowed {
                        Text("Notifications are off. Turn them on in iPhone Settings to get reminders.")
                            .font(.caption)
                            .foregroundColor(.red)
                    }
                    Toggle("Show Returned Items", isOn: $showReturned)
                    Toggle("Dark Mode", isOn: $isDarkMode)
                }

                // save name and phone
                Section {
                    Button("Save Changes") {
                        saveDetails()
                    }
                    .disabled(name.isEmpty)
                }

                // log out and go back to the login page
                Section {
                    Button("Log Out") {
                        isLoggedIn = false
                    }
                    .foregroundColor(.red)
                }
            }
            .navigationTitle("Profile")
            .alert(isPresented: $showAlert) {
                Alert(title: Text(alertTitle), message: Text(alertMessage), dismissButton: .default(Text("OK")))
            }
            .onAppear {
                // fill the fields with the saved values
                name = userName
                phone = userPhone
            }
        }
    }

    // check name and phone then save
    func saveDetails() {
        if name.isEmpty {
            alertTitle = "Missing Name"
            alertMessage = "Please enter your name."
            showAlert = true
            return
        }

        // phone is optional, but if written it must be 10 digits
        if !phone.isEmpty && phone.count != 10 {
            alertTitle = "Invalid Phone"
            alertMessage = "Phone number must be 10 digits, like 0501234567."
            showAlert = true
            return
        }

        userName = name
        userPhone = phone
        alertTitle = "Saved"
        alertMessage = "Your details have been saved."
        showAlert = true
    }
}

#Preview {
    ProfileView()
        .modelContainer(for: Item.self)
}
