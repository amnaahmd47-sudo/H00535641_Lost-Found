//
//  CampusMapView.swift
//  H00535641_Lost&Found
//
//

import SwiftUI
import SwiftData
import MapKit

// places on HCT Sharjah campus where found items are kept
extension CLLocationCoordinate2D {
    // Security Office
    static let SecurityOffice =
        CLLocationCoordinate2D(latitude: 25.2948, longitude: 55.4768)
    // Reception
    static let Reception =
        CLLocationCoordinate2D(latitude: 25.2944, longitude: 55.4772)
    // Library
    static let Library =
        CLLocationCoordinate2D(latitude: 25.2940, longitude: 55.4777)
    // Cafeteria
    static let Cafeteria =
        CLLocationCoordinate2D(latitude: 25.2946, longitude: 55.4781)
    // Gym
    static let Gym =
        CLLocationCoordinate2D(latitude: 25.2937, longitude: 55.4767)
    // Block C
    static let BlockC =
        CLLocationCoordinate2D(latitude: 25.2952, longitude: 55.4776)
}

struct CampusMapView: View {
    // asks for location permission
    let locationManager = LocationManager()

    // all saved posts
    @Query private var items: [Item]

    // start the map on the campus
    @State private var position: MapCameraPosition = .region(
        MKCoordinateRegion(center: .Reception,
                           span: MKCoordinateSpan(latitudeDelta: 0.003, longitudeDelta: 0.003))
    )

    // map style the user picks
    @State private var mapType: String = "Hybrid"
    let mapTypes: [String] = ["Standard", "Hybrid", "Imagery"]

    // style that matches the picker
    var selectedStyle: MapStyle {
        if mapType == "Standard" {
            return .standard
        } else if mapType == "Imagery" {
            return .imagery
        } else {
            return .hybrid
        }
    }

    var body: some View {
        VStack(spacing: 0) {
            // switch the map style
            Picker("Map Style", selection: $mapType) {
                ForEach(mapTypes, id: \.self) { type in
                    Text(type)
                }
            }
            .pickerStyle(SegmentedPickerStyle())
            .padding()

            Map(position: $position, interactionModes: [.pan, .zoom, .pitch]) {
                // security office with its found items
                Annotation("Security Office", coordinate: .SecurityOffice, anchor: .bottom) {
                    PlacePin(icon: "shield.fill", color: .red, label: "\(itemsKept(at: "Security Office").count) items")
                }

                // reception with its found items
                Annotation("Reception", coordinate: .Reception, anchor: .bottom) {
                    PlacePin(icon: "person.fill", color: .blue, label: "\(itemsKept(at: "Reception").count) items")
                }

                // library
                Annotation("Library", coordinate: .Library, anchor: .bottom) {
                    PlacePin(icon: "books.vertical.fill", color: .orange, label: "Library")
                }

                // other places on campus
                Marker("Cafeteria", systemImage: "fork.knife", coordinate: .Cafeteria)
                    .tint(.green)
                Marker("Gym", systemImage: "figure.run", coordinate: .Gym)
                    .tint(.purple)
                Marker("Block C", systemImage: "building.2", coordinate: .BlockC)
                    .tint(.gray)

                // posts saved with a location, tap to see details
                ForEach(items) { item in
                    if item.latitude != 0.0 {
                        Annotation(item.title, coordinate: CLLocationCoordinate2D(latitude: item.latitude, longitude: item.longitude), anchor: .bottom) {
                            NavigationLink(destination: ItemDetailView(item: item)) {
                                PlacePin(icon: item.icon, color: item.isLost ? .red : .green, label: item.isLost ? "Lost" : "Found")
                            }
                        }
                    }
                }
            }
            .mapStyle(selectedStyle)
            .mapControls {
                MapPitchToggle()
                MapUserLocationButton()
                MapCompass()
            }
        }
        .navigationTitle("Campus Map")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            locationManager.requestPermission()
        }
    }

    // found items that are kept at a place and not returned yet
    func itemsKept(at place: String) -> [Item] {
        var result: [Item] = []
        for item in items {
            if !item.isLost && !item.isReturned && item.keptAt == place {
                result.append(item)
            }
        }
        return result
    }
}

// round pin with an icon and a small label
struct PlacePin: View {
    let icon: String
    let color: Color
    let label: String

    var body: some View {
        VStack(spacing: 4) {
            Image(systemName: icon)
                .foregroundColor(.white)
                .frame(width: 36, height: 36)
                .background(color)
                .cornerRadius(18)

            Text(label)
                .font(.caption)
                .foregroundColor(.black)
                .padding(.horizontal, 6)
                .padding(.vertical, 2)
                .background(Color.white)
                .cornerRadius(8)
        }
    }
}

#Preview {
    NavigationStack {
        CampusMapView()
    }
    .modelContainer(for: Item.self)
}
