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
        
        do{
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
            //            print("Found location: (name):\(name), (lat):\(lat), (lon):\(lon)")
            
            return (name, lat, lon)
        }catch {
            throw WeatherMapError.geocodingFailed("Error: Geocoding failed for \(address)")
        }
    }
    
    func findPOIs(lat: Double, lon: Double, limit: Int = 5) async throws -> [AnnotationModel] {
        // Uses `MKLocalSearch` to find Points of Interest (POIs), specifically "Tourist Attractions," within a small region around the given latitude and longitude.
        let searchRequest = MKLocalSearch.Request()
        
        searchRequest.naturalLanguageQuery = "Tourist Attractions"
        
        // set region
        searchRequest.region = MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: lat, longitude: lon),
            latitudinalMeters: 2000,
            longitudinalMeters: 2000)
        
        // Executes the search request.
        let search = MKLocalSearch(request: searchRequest)
        let response = try await search.start()
        
        let places = response.mapItems.compactMap{item -> AnnotationModel? in
            guard let name = item.name,
                  let location = item.placemark.location else{
                return nil
            }
            
            // Maps the `MKMapItem` results into an array of `AnnotationModel`s, filtering out any without a name.
            
            return AnnotationModel(
                name: name,
                latitude: location.coordinate.latitude,
                longitude: location.coordinate.longitude
            )}
        
        
        // Limits the final array size to the specified `limit`.
        return Array(places.prefix(limit))
    }
}
