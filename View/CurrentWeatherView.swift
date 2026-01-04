//
//  CurrentWeatherView.swift
//  WeatherDashboardTemplate
//
//  Created by girish lukka on 18/10/2025.
//

import SwiftUI
import SwiftData


struct CurrentWeatherView: View {
    @EnvironmentObject var vm: MainAppViewModel
    
    var body: some View {
        ZStack{
            LinearGradient(
                colors: [
                    .blue.opacity(0.5),
                    .purple.opacity(0.2)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing:20){
                if vm.isLoading{
                    ProgressView()
                }
                
                else if let currentWeather = vm.currentWeather{
                    HStack(alignment: .top){
                        Text(vm.activePlaceName)
                            .font(.largeTitle)
                            .bold()
                        
                        Spacer()
                        
                        let dateTime = DateFormatterUtils.formattedDate(
                            from: currentWeather.dt, format: "EEEE, MMM d")
                        
                        Text(dateTime)
                    }
                    .padding()
                    
                    
                    
                    VStack(alignment:.leading, spacing:20){
                        let temp = Int(round(currentWeather.temp))
                        
                        let weatherAdvice = WeatherAdviceCategory.from(
                            temp: Double(temp),
                            description: currentWeather.weather.description
                        )
                        
                        HStack(spacing: 12){
                            Text("\(temp)°C")
                                .font(.system(size: 40, weight: .bold))
                            
                            Spacer()
                            
                            let value = weatherAdvice.icon
                            
                            Image(systemName: value)
                                .font(.system(size: 40, weight: .bold))
                        }
                        
                        VStack(alignment:.leading, spacing: 12){
                            
                            let weather = currentWeather.weather.first
                            
                            Text(weather?.main ?? "")
                                .font(.system(size: 20, weight: .bold))
                            
                            
                            if let today = todayForecast {
                                HStack(spacing: 12) {
                                    
                                    HStack{
                                        Image(systemName: "arrow.up")
                                        Text("\(Int(today.temp.max))°C")
                                    }
                                    
                                    HStack{
                                        Image(systemName: "arrow.down")
                                        Text("\(Int(today.temp.min))°C")
                                    }
                                }
                                .font(.caption)
                                
                            }
                            
                        }
                        
                        Divider()
                            .background(Color.gray.opacity(0.5))
                        
                        VStack(alignment: .leading, spacing: 12){
                            HStack(){
                                Text("Details")
                                    .font(.system(size: 20, weight: .bold))
                            }
                            
                            
                            // Pressure
                            DetailRow(
                                icon: "gauge",
                                label: "Pressure",
                                value: "\(currentWeather.pressure) hPa"
                            )
                            
                            // Sunrise
                            let sunriseTime = DateFormatterUtils.formattedDate(from: currentWeather.sunrise, format: "HH:mm")
                            
                            DetailRow(
                                icon: "sunrise.fill",
                                label: "Sunrise",
                                value: sunriseTime
                            )
                            
                            // Sunset
                            let sunsetTime = DateFormatterUtils.formattedDate(from: currentWeather.sunset, format: "HH:mm")
                            
                            DetailRow(
                                icon: "sunset.fill",
                                label: "Sunset",
                                value: sunsetTime
                            )
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        
                        Divider()
                            .background(Color.gray.opacity(0.5))
                        
                        HStack(alignment: .center, spacing: 15) {
                            Image(systemName: weatherAdvice.icon)
                                .font(.largeTitle)
                                .foregroundStyle(.green)
                            
                            Text(weatherAdvice.adviceText)
                                .font(.subheadline)
                                .foregroundStyle(.primary)
                            
                            Spacer()
   
                        }
                        .padding()
                        .background(Color.gray.opacity(0.4)) // Semi-transparent card
                        .clipShape(RoundedRectangle(cornerRadius: 15))
                        
                        Spacer()
                    }
                    .padding()
                    .background(Color.white.opacity(0.2)) // Semi-transparent card
                    .clipShape(RoundedRectangle(cornerRadius: 15))
                    
                    
                }else{
                    Text("No Data")
                }
            }
            .frame(height: 600)
            .padding(20)
        }
    }
    
    var todayForecast: Daily?{
        vm.forecast.first
    }
    
    struct DetailRow: View {
        let icon: String
        let label: String
        let value: String
        
        var body: some View {
            HStack {
                Image(systemName: icon)
                    .foregroundStyle(.blue)
                    .frame(width: 30)
                
                Text(label)
                    .font(.body)
                
                Spacer()
                    
                
                Text(value)
                    .font(.headline)
            }
        }
    }
}

#Preview {
    let vm = MainAppViewModel(context: ModelContext(ModelContainer.preview))
    CurrentWeatherView()
        .environmentObject(vm)
}
