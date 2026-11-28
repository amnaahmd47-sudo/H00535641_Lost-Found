//
//  LocationManager.swift
//  H00535641_Lost&Found
//
//

import Foundation
import CoreLocation

// asks the user for location permission
class LocationManager: NSObject, CLLocationManagerDelegate {
    private let manager = CLLocationManager()

    override init() {
        super.init()
        manager.delegate = self
    }

    // show the permission message
    func requestPermission() {
        manager.requestWhenInUseAuthorization()
    }

    // the user's current location (nil if not found yet)
    func currentLocation() -> CLLocationCoordinate2D? {
        return manager.location?.coordinate
    }

    // called when the user changes the permission
    func locationManager(_ manager: CLLocationManager, didChangeAuthorization status: CLAuthorizationStatus) {
        switch status {
        case .notDetermined:
            print("Location permission: not determined.")
        case .restricted, .denied:
            print("Location permission: denied/restricted.")
        case .authorizedWhenInUse, .authorizedAlways:
            print("Location permission: granted.")
            // start finding the user's location
            manager.startUpdatingLocation()
        @unknown default:
            print("Unknown authorization status.")
        }
    }
}
