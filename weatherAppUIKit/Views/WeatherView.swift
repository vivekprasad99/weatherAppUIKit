//
//  WeatherView.swift
//  weatherAppUIKit
//
//  Created by vivek@fraazo on 29/01/26.
//

import Foundation
import UIKit

protocol WeatherViewDelegate: AnyObject {
    func didTapFetchWeather()
}

class WeatherView : UIView {
    weak var delegate: WeatherViewDelegate?
    
    lazy var titleLabel: UILabel = {
        let label = UILabel()
        label.text = "Weather App"
        label.font = UIFont.systemFont(ofSize: 36)
        label.textColor = .white
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    lazy var weatherLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Sunny"
        label.font = UIFont.systemFont(ofSize: 24)
        label.textColor = .white
        return label
    }()
    
    lazy var tempLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "75℉"
        label.font = UIFont.systemFont(ofSize: 36)
        label.textColor = .white
        
        return label
    }()
    
    lazy var minMaxTempLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Min: 56℉, Max: 80℉"
        label.font = UIFont.systemFont(ofSize: 18)
        label.textColor = .white
        return label
    }()
    
    lazy var windSpeedLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Wind Speed: 12 mph"
        label.font = UIFont.systemFont(ofSize: 18)
        label.textColor = .white
        return label
    }()
    
    lazy var humidityLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Humidity: 54%"
        label.font = UIFont.systemFont(ofSize: 18)
        label.textColor = .white
        return label
    }()
    
    lazy var getWeatherButton: UIButton = {
        let button = UIButton()
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle("Get Weather", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = .systemBlue
        button.layer.cornerRadius = 10
        return button
    }()
    
    lazy var acyivityIndicator: UIActivityIndicatorView = {
        let indicator = UIActivityIndicatorView(style: .large)
        indicator.translatesAutoresizingMaskIntoConstraints = false
        indicator.color = .white
        return indicator
    }()
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    private func setupUI() {
        self.backgroundColor = .orange
        [titleLabel,weatherLabel,tempLabel,minMaxTempLabel,windSpeedLabel,humidityLabel,getWeatherButton,acyivityIndicator].forEach { subview in
            addSubview(subview)
        }
        
        let constraints: [NSLayoutConstraint] = [
            titleLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
            titleLabel.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor, constant: 20),
            weatherLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
            weatherLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 10),
            tempLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
            tempLabel.topAnchor.constraint(equalTo: weatherLabel.bottomAnchor, constant: 10),
            minMaxTempLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
            minMaxTempLabel.topAnchor.constraint(equalTo: tempLabel.bottomAnchor, constant: 10),
            windSpeedLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
            windSpeedLabel.topAnchor.constraint(equalTo: minMaxTempLabel.bottomAnchor, constant: 10),
            humidityLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
            humidityLabel.topAnchor.constraint(equalTo: windSpeedLabel.bottomAnchor, constant: 10),
            getWeatherButton.centerXAnchor.constraint(equalTo: centerXAnchor),
            getWeatherButton.bottomAnchor.constraint(equalTo: safeAreaLayoutGuide.bottomAnchor, constant: 10),
            getWeatherButton.widthAnchor.constraint(equalToConstant: 150),
            getWeatherButton.heightAnchor.constraint(equalToConstant: 50),
            acyivityIndicator.centerXAnchor.constraint(equalTo: centerXAnchor),
            acyivityIndicator.centerYAnchor.constraint(equalTo: centerYAnchor)
        ]
        
        NSLayoutConstraint.activate(constraints)
        
        getWeatherButton.addTarget(self, action: #selector(fetchWeather), for: .touchUpInside)
    }
    
    @objc private func fetchWeather() {
        acyivityIndicator.startAnimating()
        delegate?.didTapFetchWeather()
    }
}
