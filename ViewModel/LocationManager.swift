//
//  LocationManager.swift
//  WeatherDashboardTemplate
//
//  Created by girish lukka on 18/10/2025.
//

import Foundation
import CoreLocation
import MapKit


@MainActor
final class LocationManager {

    func geocodeAddress(_ address: String) async throws -> (name: String, lat: Double, lon: Double) {
        // Uses `CLGeocoder` to convert a string address into geographic coordinates.
        let geoCoder = CLGeocoder()
        // Extracts the name, latitude, and longitude from the first resulting placemark.
        let placemarks = try await geoCoder.geocodeAddressString(address)
        
            guard let placemark = placemarks.first,
                  let location = placemark.location else {
                throw WeatherMapError.geocodingFailed("No location found for \(address)")
            }
            
            let lon = location.coordinate.longitude
            let lat = location.coordinate.latitude
            let name = placemark.name ?? "Unknown Location"
//            print("Found location: \(name), \(lat), \(lon)")
            
            return (name, lat, lon)
                
            
        
        // Throws a `WeatherMapError.geocodingFailed` if no valid location can be found.

//         DUMMY RETURN TO SATISFY COMPILER
//        preconditionFailure("Stubbed function not implemented. Requires a (name: String, lat: Double, lon: Double) return.")
    }

    func findPOIs(lat: Double, lon: Double, limit: Int = 5) async throws -> [AnnotationModel] {
        // Uses `MKLocalSearch` to find Points of Interest (POIs), specifically "Tourist Attractions," within a small region around the given latitude and longitude.
        // Executes the search request.
        // Maps the `MKMapItem` results into an array of `AnnotationModel`s, filtering out any without a name.
        // Limits the final array size to the specified `limit`.

        // DUMMY RETURN TO SATISFY COMPILER
        preconditionFailure("Stubbed function not implemented. Requires a [AnnotationModel] return.")
    }
}
