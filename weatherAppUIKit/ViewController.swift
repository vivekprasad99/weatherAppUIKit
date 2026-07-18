//
//  ViewController.swift
//  weatherAppUIKit
//
//  Created by vivek@fraazo on 27/01/26.
//

import UIKit
internal import _LocationEssentials

class ViewController: UIViewController {
    
    let locationManager = LocationManager()
    let apiManager = APIManager()
    var weatherResponse : WeatherResponse?
    
    lazy var weatherView: WeatherView = {
        return WeatherView()
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        self.view = weatherView
        weatherView.delegate = self
        
    }


}


extension ViewController: WeatherViewDelegate {
    func didTapFetchWeather() {
        locationManager.requestLocation()
        
        Task {
            
            do {
                weatherResponse = try await apiManager.getWeatherFor(lat: locationManager.location?.latitude ?? 0, lon: locationManager.location?.longitude ?? 0)
                
                weatherView.titleLabel.text = "Weather for \(weatherResponse?.name ?? "")"
                
                weatherView.weatherLabel.text = weatherResponse?.weather[0].main
                weatherView.tempLabel.text = "Temp: \(weatherResponse?.main.temp ?? 0)"
                weatherView.minMaxTempLabel.text = "Min: \(weatherResponse?.main.temp_min ?? 0)"
                weatherView.acyivityIndicator.stopAnimating()
                
                
            } catch {
                print(error)
                weatherView.acyivityIndicator.stopAnimating()
            }
        }
    }
}
