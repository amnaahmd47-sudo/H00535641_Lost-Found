//
//  ItemDetailView.swift
//  H00535641_Lost&Found
//
//

import SwiftUI
import SwiftData

struct ItemDetailView: View {
    // the post that was tapped on home
    let item: Item

    // database and go back
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) var dismiss

    // reminders on or off (from Profile)
    @AppStorage("remindersOn") private var remindersOn: Bool = true

    // alert after marking returned
    @State private var showAlert: Bool = false

    // open edit page
    @State private var showEdit: Bool = false

    // ask before deleting
    @State private var showDeleteAlert: Bool = false

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // item picture
            Image(systemName: item.icon)
                .font(.system(size: 70))
                .foregroundColor(.blue)
                .frame(maxWidth: .infinity)
                .frame(height: 180)
                .background(Color.gray.opacity(0.15))
                .cornerRadius(12)

            // title and lost or found label
            HStack {
                Text(item.title)
                    .font(.largeTitle)
                    .bold()

                Spacer()

                Text(item.isLost ? "LOST" : "FOUND")
                    .font(.caption)
                    .bold()
                    .foregroundColor(item.isLost ? Color.red : Color.green)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background((item.isLost ? Color.red : Color.green).opacity(0.15))
                    .cornerRadius(10)
            }

            // item info
            Text("Category: \(item.category)")
                .font(.subheadline)
            Text("Place: \(item.place)")
                .font(.subheadline)

            // date lost or found
            HStack {
                Text(item.isLost ? "Date lost:" : "Date found:")
                Text(item.date, style: .date)
            }
            .font(.subheadline)
            Text("Contact: \(item.phone)")
                .font(.subheadline)

            // location saved with the post
            if item.latitude != 0.0 {
                Text("Location saved on the map")
                    .font(.subheadline)
                    .foregroundColor(.blue)
            }

            // where the found item is kept
            if !item.isLost && !item.keptAt.isEmpty {
                Text("Kept at: \(item.keptAt)")
                    .font(.subheadline)
                    .foregroundColor(.green)
            }

            // description (only if the user wrote one)
            if !item.details.isEmpty {
                Text("Details")
                    .font(.title2)
                    .padding(.top)
                Text(item.details)
                    .foregroundColor(.secondary)
            }

            // returned status
            if item.isReturned {
                Text("This item was returned to its owner")
                    .font(.headline)
                    .foregroundColor(.green)
                    .padding(.top)
            }

            Spacer()

            // mark as returned (update)
            Button(action: {
                item.isReturned = !item.isReturned
                showAlert = true

                // notification when the item is returned
                if item.isReturned && remindersOn {
                    scheduleReminder(title: "\(item.title) was returned",
                                     body: "Thank you for using Lost & Found.",
                                     seconds: 5)
                }
            }) {
                Text(item.isReturned ? "Mark as Not Returned" : "Mark as Returned")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(item.isReturned ? Color.gray : Color.green)
                    .foregroundColor(.white)
                    .cornerRadius(12)
            }

            // message after marking returned
            .alert(isPresented: $showAlert) {
                Alert(title: Text("Updated"), message: Text(item.isReturned ? "Marked as returned." : "Marked as not returned."), dismissButton: .default(Text("OK")))
            }

            // delete this post (delete)
            Button(action: {
                showDeleteAlert = true
            }) {
                Text("Delete Post")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.red.opacity(0.15))
                    .foregroundColor(.red)
                    .cornerRadius(12)
            }
            .alert(isPresented: $showDeleteAlert) {
                Alert(
                    title: Text("Delete this post?"),
                    message: Text("This cannot be undone."),
                    primaryButton: .destructive(Text("Delete")) {
                        // go back first, then delete
                        dismiss()
                        modelContext.delete(item)
                    },
                    secondaryButton: .cancel()
                )
            }
        }
        .padding()
        .navigationTitle(item.title)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            // edit button
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("Edit") {
                    showEdit = true
                }
            }
        }
        .sheet(isPresented: $showEdit) {
            EditItemView(item: item)
        }
    }
}
