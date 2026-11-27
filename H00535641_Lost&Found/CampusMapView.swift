//
//  CampusMapView.swift
//  H00535641_Lost&Found
//
//

import SwiftUI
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
}

struct CampusMapView: View {
    // asks for location permission
    let locationManager = LocationManager()

    var body: some View {
        Map(interactionModes: [.pan, .zoom, .pitch]) {
            Marker("Security Office",
                   systemImage: "shield.fill", coordinate: .SecurityOffice)
                .tint(.red)

            Marker("Reception",
                   systemImage: "person.fill", coordinate: .Reception)
                .tint(.blue)

            Marker("Library",
                   systemImage: "books.vertical.fill", coordinate: .Library)
                .tint(.orange)
        }
        .mapStyle(.standard(elevation: .realistic))
        .mapControls {
            MapPitchToggle()
            MapUserLocationButton()
            MapCompass()
        }
        .navigationTitle("Campus Map")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            locationManager.requestPermission()
        }
    }
}

#Preview {
    NavigationStack {
        CampusMapView()
    }
}
