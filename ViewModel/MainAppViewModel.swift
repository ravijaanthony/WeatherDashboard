//
//  MainAppViewModel.swift
//  WeatherDashboardTemplate
//
//  Created by girish lukka on 18/10/2025.
//

import SwiftUI
import SwiftData
import MapKit

@MainActor
final class MainAppViewModel: ObservableObject {
    @Published var query = ""
    @Published var currentWeather: Weather?
    @Published var forecast: [Daily] = []
    @Published var pois: [AnnotationModel] = []
    @Published var mapRegion = MKCoordinateRegion()
    @Published var visited: [Place] = []
    @Published var isLoading = false
    @Published var appError: WeatherMapError?
    @Published var activePlaceName: String = ""
    private let defaultPlaceName = "London"
    @Published var selectedTab: Int = 0
    
    /// Create and use a WeatherService model (class) to manage fetching and decoding weather data
    private let weatherService = WeatherService()
    
    /// Create and use a LocationManager model (class) to manage address conversion and tourist places
    private let locationManager = LocationManager()
    
    /// Use a context to manage database operations
    private let context: ModelContext
    
    init(context: ModelContext) {
        // Initialize the ModelContext and attempt to fetch previously visited places from SwiftData, sorted by most recent use.
        // If no visited places exist (first launch), load the default location.
        // Otherwise, load the most recently used place.
        self.context = context
        
        // Corrected FetchDescriptor to include sorting by 'lastUsedAt' in reverse order.
        let descriptor = FetchDescriptor<Place>(sortBy: [SortDescriptor(\.lastUsedAt, order: .reverse)])
        
        do{
            // fetch data and assign to visited array
            let result = try context.fetch(descriptor)
            self.visited = result
        }catch{
            print("Failed to fetch place: \(error)")
            self.visited = [] // for safty
        }
        
        // First launch: no data → perform full London setup
        if visited.isEmpty {
            Task {
                await loadDefaultLocation()
            }
        } else if let mostRecent = visited.first {
            // Otherwise, load most recently used place
            Task {
                await loadLocation(fromPlace: mostRecent)
            }
        }
    }
    
    func submitQuery() {
        let city = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !city.isEmpty else {
            appError = .missingData(message: "Please enter a valid location.")
            return
        }
        Task {
            do {
                // MARK: call loadLocation(byName:)
                try await loadLocation(byName: city)
                query = ""
            } catch {
                appError = .networkError(error)
            }
        }
    }
    
    
    func loadDefaultLocation() async {
        // Attempts to select and load the hardcoded default location name.
        // If an error occurs during selection, sets an app error.
        do{
            try await loadLocation(byName: defaultPlaceName)
        }catch{
            print("Error: \(error)")
        }
    }
    
    func search() async throws {
        // If the query is not empty, calls `select(placeNamed:)` with the current query string.
    }
    
    /// Validate weather before saving a new place; create POI children once.
    func loadLocation(byName: String) async throws {
        // Sets loading state, then attempts to load data for the given place name.
        isLoading = true
        // 1. Checks if the place is already in `visited` and, if so, loads all data for the existing `Place` object, updates its `lastUsedAt`, and saves the context.
        defer{ isLoading = false }
        
        let(placeName,lat,lon) = try await locationManager.geocodeAddress(byName)
        // 2. Otherwise, geocodes the fresh place name using `locationManager`.
        
        // 3. Fetches weather data using `weatherService` as a fail-fast check.
        let weatherData = try await weatherService.fetchWeather(lat: lat, lon: lon)
        // 4. Finds Points of Interest (POIs) using `locationManager`, converts them to `AnnotationModel`s, and associates them with the new `Place`.
        // 5. Inserts the new `Place` into the `visited` array and saves the context.
        let newPlace = Place(name: placeName, latitude: lat, longitude: lon)
        context.insert(newPlace)
        
        do{
            try context.save()
            visited.append(newPlace)
        }catch{
            print("Error: \(error)")
        }
        
        // 6. Updates UI by setting `pois`, `activePlaceName`, and focusing the map.
        self.currentWeather = weatherData.current.weather.first
        self.forecast = weatherData.daily/*.flatMap{ $0.weather }*/
        self.activePlaceName = placeName
        // 7. If any step fails, logs the error and reverts to the default location with an alert.
    }
    
    func loadLocation(fromPlace place: Place) async{
        // Sets loading state, then attempts to load all data for an existing `Place` object.
        // Updates the place's `lastUsedAt` and saves the context upon success.
        // Catches and sets `appError` for any failure during the load process.
    }
    
    private func revertToDefaultWithAlert(message: String) async {
        // Sets an `appError` with the given message, then calls `loadDefaultLocation()` to switch back to the default.
    }
    
    func focus(on coordinate: CLLocationCoordinate2D, zoom: Double = 0.02) {
        // Animates the map region to center on the given coordinate with a specified zoom level (span).
    }
    
    private func loadAll(for place: Place) async throws {
        // Sets `activePlaceName` and prints a loading message.
        self.activePlaceName = place.name
        
        // Update time of accessing the location
        place.lastUsedAt = Date()
        try? context.save()
        
        // Update UI to show the last entry first
        if let indexUpdate = visited.firstIndex(of: place), indexUpdate != 0 {
            visited.remove(at: indexUpdate)
            visited.insert(place, at: 0)
        }
        
        // Always refreshes weather data from the API.
        let weatherData = try await weatherService.fetchWeather(lat: place.latitude, lon: place.longitude)
        self.currentWeather = weatherData.current.weather.first

        // Checks if the `Place` object has existing annotations (POIs).
        // If annotations are empty, fetches new POIs via `MKLocalSearch`, converts them to `AnnotationModel`s, adds them to the `Place`, saves the context, and sets `self.pois`.
        // If annotations exist, uses the cached list for `self.pois`.
        // Calls `focus(on:zoom:)` to update the map view.
        // Ensures the place is at the top of the `visited` list (if not already).
    }
    
    func delete(place: Place) {
        // Deletes the given `Place` object from the ModelContext and removes it from the `visited` array.
        // Attempts to save the context.
    }
    
}
