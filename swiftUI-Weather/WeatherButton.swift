//
//  WeatherButton.swift
//  swiftUI-Weather
//
//  Created by Asli Nur Mahmutoglu on 6.10.2025.
//

import SwiftUI

struct WeatherButton: View {
    
    var title: String
    var textColor: Color
    var backgroundColor: Color
    
    var body: some View {
        Text(title)
            .frame(width: 200, height: 50)
            .background(backgroundColor)
            .foregroundStyle(textColor)
            .font(.system(size: 20, weight: .bold, design: .default))}
}
