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
        VStack{
            //Text("Image shows the information to be presented in this view")
            
            if vm.isLoading{}
            
            else if let weather = vm.currentWeather{
                HStack{
                    Text(vm.activePlaceName)
                        .font(.title)
                    Spacer()
                    Text("Test")
                }
                Text(weather.main)
                
                VStack{
                    let weatherIcon = weather.icon
                    AsyncImage(url: URL(string: "https://openweathermap.org/img/wn/\(weatherIcon)@2x.png"))
                }
                
                Text(weather.description)
                    .font(.callout)
            }else{
                Text("No Data")
            }
             
            /*
            Spacer()
            Image("now")
                .resizable()
            
            Spacer()*/
            
        }
        .frame(height: 600)
        .padding(20)
    }
}

#Preview {
    let vm = MainAppViewModel(context: ModelContext(ModelContainer.preview))
    CurrentWeatherView()
        .environmentObject(vm)
}
