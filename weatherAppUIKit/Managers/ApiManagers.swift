//
//  ApiManagers.swift
//  weatherAppUIKit
//
//  Created by vivek@fraazo on 04/02/26.
//

import CoreLocation
import Foundation

final class APIManager {
    let apiKey = "1b872012f4c003d5c422962413f8f86c"
    let baseURL = "https://api.openweathermap.org/data/2.5/"

    func getWeatherFor(lat: CLLocationDegrees, lon: CLLocationDegrees) async throws -> WeatherResponse {
        guard let url = URL(string: baseURL + "weather?lat=\(lat)&lon=\(lon)&appid=\(apiKey)") else {
            throw URLError(.badURL)
        }

        let (data, response) = try await URLSession.shared.data(from: url)

        // 🔍 RAW JSON PRINT
        if let jsonString = String(data: data, encoding: .utf8) {
            print("🌍 Weather API Raw Response:")
            print(jsonString)
        }

        return try JSONDecoder().decode(WeatherResponse.self, from: data)
    }

}
