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

    // user input
    @State private var name: String = ""
    @State private var phone: String = ""

    // alert
    @State private var showAlert: Bool = false

    // all saved posts
    @Query private var items: [Item]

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
                    Text("Lost items: \(countLost())")
                    Text("Found items: \(countFound())")
                    Text("Returned items: \(countReturned())")
                }

                // app settings
                Section("Settings") {
                    Toggle("Reminders", isOn: $remindersOn)
                    Toggle("Show Returned Items", isOn: $showReturned)
                    Toggle("Dark Mode", isOn: $isDarkMode)
                }

                // save name and phone
                Section {
                    Button("Save Changes") {
                        userName = name
                        userPhone = phone
                        showAlert = true
                    }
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
                Alert(title: Text("Saved"), message: Text("Your details have been saved."), dismissButton: .default(Text("OK")))
            }
            .onAppear {
                // fill the fields with the saved values
                name = userName
                phone = userPhone
            }
        }
    }

    // count lost posts
    func countLost() -> Int {
        var count = 0
        for item in items {
            if item.isLost {
                count += 1
            }
        }
        return count
    }

    // count found posts
    func countFound() -> Int {
        var count = 0
        for item in items {
            if !item.isLost {
                count += 1
            }
        }
        return count
    }

    // count returned posts
    func countReturned() -> Int {
        var count = 0
        for item in items {
            if item.isReturned {
                count += 1
            }
        }
        return count
    }
}

#Preview {
    ProfileView()
        .modelContainer(for: Item.self)
}
