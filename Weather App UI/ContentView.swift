//
//  ContentView.swift
//  Weather App UI
//
//  Created by Rimsha on 14/01/2026.
//

import SwiftUI

struct ContentView: View {
    @State private var isNight = false
    var body: some View {
        ZStack {
            BackgroundView(isNight: $isNight )
            MainWeatherStatusView(imageName: "cloud.sun.fill", temperature: 35)
            HStack(spacing: 20){
                WeatherDayView(dayOfWeek: "TUE", imageName: isNight ? "moon.stars.fill" : "cloud.sun.fill", temperature: 32)
                WeatherDayView(dayOfWeek: "WED", imageName: isNight ? "moon.fill" : "sun.max.fill", temperature: 40)
                WeatherDayView(dayOfWeek: "THUR", imageName: "cloud.fill", temperature: 25)
                WeatherDayView(dayOfWeek: "FRI", imageName: "cloud.rain.fill", temperature: 22)
                WeatherDayView(dayOfWeek: "SAT", imageName:
                            "cloud.sun.fill", temperature: 28)
            }
            Spacer()

           
            Button {
                isNight.toggle()            } label: {
                    WeatherButton(title: "Change day time", textColor: .white, backgroundColor: .blue)
                    
            }
            .frame(maxHeight: .infinity, alignment: .bottom)
            .padding(.bottom, 30)

            Spacer()
        }
       

        
    }
}

#Preview {
    ContentView()
}
struct WeatherDayView: View {
    var dayOfWeek: String
    var imageName: String
    var temperature: Int
    
    var body: some View {
        VStack{
            Text(dayOfWeek)

                .font(.system(size: 22, weight: .medium, design: .default))
                .foregroundColor(.white)
                .padding(.top,250)
            VStack(spacing: 8){
                Image(systemName: imageName)
                    .renderingMode(.original)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 50,height: 50)
                
                Text("\(temperature)°")
                    .font(.system(size: 28, weight: .bold, design: .default))
                    .foregroundColor(.white)
                
                
            }
            
        }
        
    }
}

struct BackgroundView: View {
    @Binding var isNight: Bool
    
    var body: some View {
        LinearGradient(colors: [isNight ? .black:  .blue, isNight ? .gray: Color(".LightBlue")],
                       startPoint: .topLeading,
                       endPoint: .bottomTrailing)
        
        .edgesIgnoringSafeArea(.all)    }
}
struct CityView: View {
    var cityName: String
    
    var body: some View {
        Text(cityName)
            .font(.system(size: 42, weight: .bold, design: .default))
            .foregroundColor(.white)
            .padding(.top,50)
    }
}


struct MainWeatherStatusView: View {
    var imageName: String
    var temperature: Int
    var body: some View {
        VStack{
            VStack(spacing: 10){
           CityView(cityName: "Lahore, PK")
            
                Image(systemName: imageName)
                    .renderingMode(.original)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 180,height: 180)
                
                Text("\(temperature)°")
                    .font(.system(size: 62, weight: .medium, design: .default))
                    .foregroundColor(.white)
                
            }
            Spacer()
        }
        .padding(.bottom,40)

    }
}

struct WeatherButton: View{
    var title: String
    var textColor: Color
    var backgroundColor: Color
    
    var body: some View{
        Text(title)

        
        .fontWeight(.medium)
        .foregroundColor(textColor)
        .padding()
        .background(backgroundColor)
        .cornerRadius(10)
    }
}
