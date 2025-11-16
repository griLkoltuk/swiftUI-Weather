//
//  ContentView.swift
//  swiftUI-Weather
//
//  Created by Asli Nur Mahmutoglu on 6.10.2025.
//

import SwiftUI

struct ContentView: View {
    
    @State private var isNight = false
    
    var body: some View {
        ZStack{
            BackgroundView(topColor: isNight ? .black : .blue,
                           bottomColor: isNight ? .gray: Color("lightBlue"))
            
            VStack{
                CityTextView(cityName: "İstanbul")
                MainWeatherView(temperature: 23, imageName: isNight ? "moon.fill" :"cloud.sun.fill")
            .padding(.bottom, 50)
            
            HStack(spacing: 14){
                WeatherDayView(dayOfWeek: "TUE",
                               imageName: "cloud.sun.fill",
                               temperature: 23)
                WeatherDayView(dayOfWeek: "WED",
                               imageName: "sun.max.fill",
                               temperature: 25)
                WeatherDayView(dayOfWeek: "THU",
                               imageName: "wind.snow",
                               temperature: 12)
                WeatherDayView(dayOfWeek: "FRI",
                               imageName: "sunset.fill",
                               temperature: 13)
                WeatherDayView(dayOfWeek: "SAT",
                               imageName: "cloud.rain.fill",
                               temperature: 10)
            }
            Spacer()
            
            Button {
                isNight.toggle()
            } label: {
                WeatherButton(title: "Change Day Time", textColor: .blue, backgroundColor: .white)}
            .clipShape(Capsule()) //instead of cornerRadius
            Spacer()
                
            }
        }
    }
}

#Preview {
    ContentView()
}

struct BackgroundView: View {
    
    var topColor: Color
    var bottomColor: Color
    
    var body: some View {
            LinearGradient(gradient: Gradient(colors:[topColor, bottomColor]),
                           startPoint: .topLeading,
                           endPoint: .bottomTrailing)
            .edgesIgnoringSafeArea(.all)
    }
}

struct CityTextView: View {
    var cityName: String
    
    var body: some View {
        Text(cityName)
            .font(.system(size: 32, weight: .medium, design: .default))
            .foregroundStyle(Color.white)
            .padding()
    }
}

struct MainWeatherView: View {
    var temperature: Int
    var imageName: String
    
    var body: some View {
        VStack(spacing:5){
            Image(systemName: imageName)
                .renderingMode(.original)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 180, height:180)
            
            Text("\(temperature)°C")
                .font(.system(size: 70, weight: .medium))
                .foregroundStyle(.white)
        }
    }
}

struct WeatherDayView: View {
    
    var dayOfWeek: String
    var imageName: String
    var temperature: Int
    
    var body: some View {
        VStack{
            Text(dayOfWeek)
                .font(.system(size: 25, weight: .medium, design: .default))
                .foregroundStyle(Color.white)
            Image(systemName: imageName)
                .renderingMode(.original)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 50, height:50)
            Text("\(temperature)°C")
                .font(.system(size: 25, weight: .medium))
                .foregroundStyle(.white)
        }
    }
}

