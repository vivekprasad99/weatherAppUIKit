//
//  WeatherResponse.swift
//  weatherAppUIKit
//
//  Created by vivek@fraazo on 04/02/26.
//

import Foundation

struct WeatherResponse: Decodable {
    var name: String
    var coord: CoordinateResponse
    var weather: [Weather]
    var main: MainResponse
    var wind: WindResponse
    
    struct CoordinateResponse: Decodable {
        var lon : Double
        var lat : Double
    }
    
    struct Weather: Decodable {
        var id: Double
        var main: String
        var description: String
        var icon: String
    }
    
    struct MainResponse: Decodable{
        var temp: Double
        var temp_min: Double
        var temp_max: Double
        var humidity: Double
    }
    
    struct WindResponse: Decodable {
        var speed: Double
        var deg : Double
    }
}
