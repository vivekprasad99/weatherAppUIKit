//
//  LocationManager.swift
//  weatherAppUIKit
//
//  Created by vivek@fraazo on 29/01/26.
//

import CoreLocation
import Foundation


final class LocationManager: NSObject, CLLocationManagerDelegate {
    let manager = CLLocationManager()
    var location : CLLocationCoordinate2D?
    
    override init() {
        super.init()
        manager.delegate = self
    }
    
    func requestLocation() {
        manager.requestWhenInUseAuthorization()
    }
}

extension LocationManager {
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        switch manager.authorizationStatus {
        case .notDetermined:
            print("auth status not known")
        case .restricted:
            print("restricted by parental control")
        case .denied:
            print("User selected dont allow location info")
        case .authorizedWhenInUse:
            manager.startUpdatingLocation()
        default:
            print("All other cases")
        }
    }
    
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        location = manager.location?.coordinate
    }
    
    func locationManager(_ manager: CLLocationManager, didFailWithError error: any Error) {
        print("Error getting the location",error)
    }
}
