//
//  WeatherService.swift
//  WeatherDashboardTemplate
//
//  Created by girish lukka on 18/10/2025.
//

import Foundation

@MainActor
final class WeatherService {
    //    let stringURL: String ="https://api.openweathermap.org/data/3.0/onecall"
    private let apiKey = "b1b15e88fa797225412429c1c50c122a1"
    
    //"https://api.openweathermap.org/data/3.0/onecall?lat=33.44&lon=-94.04&appid=\(apiKey)"
    
    func fetchWeather(lat: Double, lon: Double) async throws -> WeatherResponse
    {
        // Constructs a URL for the OpenWeatherMap OneCall API using the provided coordinates and API key.
        let stringURL: String = "https://api.openweathermap.org/data/3.0/onecall?lat=\(lat)&lon=\(lon)&appid=\(apiKey)"
        
        
        guard let url = URL(string: stringURL) else {
            throw WeatherMapError.invalidURL("Invalid URL")
        }
        
        // Performs an asynchronous network request using URLSession.
        do {
            let (data, response) = try await URLSession.shared.data(from: url)
            
            // Handle nil case
            guard let httpResponse = response as? HTTPURLResponse
            else {
                throw WeatherMapError.invalidResponse(statusCode: -1)
            }
            
            // Validates the HTTP response status code.
            let httpStatusCode = httpResponse.statusCode
            
            guard (200..<300).contains(httpStatusCode) else {
                throw WeatherMapError.invalidResponse(
                    statusCode: httpStatusCode
                )
            }
            
            // Decodes the received JSON data into a `WeatherResponse` object, using a specific date decoding strategy.
            let decoder = JSONDecoder()
            decoder.dateDecodingStrategy = .secondsSince1970
            
            let weatherResponse = try decoder.decode(
                WeatherResponse.self,
                from: data
            )
            return weatherResponse
            
            // Handles and throws specific `WeatherMapError` types for invalid URL, network failure, invalid response, and decoding errors.
        } catch let error as DecodingError {
            throw WeatherMapError.decodingError(error)
        } catch let error as URLError {
            throw WeatherMapError.networkError(error)
        }
        
        // DUMMY RETURN TO SATISFY COMPILER - you will have your own when the coding is done
        //        preconditionFailure(
        //            "Stubbed function not implemented. Requires a WeatherResponse return."
        //        )
    }
}
