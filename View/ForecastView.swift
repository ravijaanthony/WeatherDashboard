//
//  ForecastView.swift
//  WeatherDashboardTemplate
//
//  Created by girish lukka on 18/10/2025.
//

import SwiftUI
import Charts
import SwiftData


import SwiftUI
import Charts   // Include if you plan to show a chart later

// MARK: - Temperature Category
/// Example of how to categorize temperatures for display.
/// Add more cases or adjust logic as needed.
enum TempCategory: String, CaseIterable {
    case cold = "Cold"   // Example category
    case cool = "Cool"
    case warm = "Warm"
    case hot = "Hot"
    
    /// Choose a color to represent this category.
    var color: Color {
        switch self {
        case .cold:
            return .blue
            // TODO: add more cases (e.g., .cool, .warm, .hot) with colors as needed
        case .cool:
            return .cyan
        case .warm:
            return .orange
        case .hot:
            return .red
        }
    }
    
    /// Convert a Celsius temperature into a category.
    static func from(tempC: Double) -> TempCategory {
        if tempC <= 0 {
            return .cold
        }
        // TODO: add more logic for other ranges (cool, warm, hot)
        return .cold
    }
}

// MARK: - Temperature Data Model
/// A single temperature reading for the chart or list.
private struct TempData: Identifiable {
    let id = UUID()
    let time: Date          // e.g., forecast date
    let type: String        // e.g., "High" or "Low"
    let value: Double       // numeric value
    let category: TempCategory
}

// MARK: - Forecast View
/// Stubbed Forecast View that includes an image placeholder to show
/// what the final view will look like. Replace the image once real data and charts are added.
struct ForecastView: View {
    @EnvironmentObject var vm: MainAppViewModel
    
    /// Converts forecast data into chart-friendly entries.
    private var chartData: [TempData] {
        vm.forecast.flatMap { day in
            let date = Date(timeIntervalSince1970: TimeInterval(day.dt))
            return  [
                TempData(
                    time: date,
                    type: "High",
                    value: day.temp.max,
                    category: .from(tempC:day.temp.max)
                ),
                TempData(
                    time: date,
                    type: "Low",
                    value: day.temp.min,
                    category: .from(tempC: day.temp.min)
                )
            ]
        }
    }
    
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
            
            VStack() {
                // MARK: - Header Text
                //            Text("Image shows the information to be presented in this view")
                //                .font(.headline)
                //                .multilineTextAlignment(.center)
                //                .padding(.top)
                //
                //            Spacer()
                
                // MARK: - Placeholder Image
                // Replace "forecast" with the name of your image asset.
                // You can add your actual design or a wireframe image in Assets.xcassets.
                //            Image("forecast")
                //                .resizable()
                //                .scaledToFit()
                //                .frame(maxWidth: .infinity)
                //                .cornerRadius(12)
                //                .shadow(radius: 5)
                //                .padding()
                
                
                if vm.forecast.isEmpty {
                    Text("No forecast data available.")
                        .font(.headline)
                        .frame(maxWidth: .infinity, alignment: .center)
                    Spacer()
                    
                }  else{
                    VStack(alignment: .leading){
                        Text("\(vm.forecast.capacity) Day Forecast - \(vm.activePlaceName)")
                            .font(.title2)
                            .bold()
                        
                        Text("Daily Highs and Lows (°C)")
                            .font(.subheadline)
                        
                        Chart(chartData){data in
                            BarMark(x: .value("Day", data.time,unit:.weekday),
                                    y: .value("Temperature", data.value)
                            )
                            .position(by: .value("Type", data.type))
                            .foregroundStyle(by: .value("Type", data.type))
                            .cornerRadius(5) // Adds the rounded look from the screenshot
                            
                        }
                        .chartForegroundStyleScale([
                            "Low":Color.blue,
                            "High":Color.orange
                        ])
                        .chartLegend(.hidden)
                        .chartYAxis{AxisMarks(position: .trailing)}
                        .chartXAxis {
                            AxisMarks(values: .stride(by: .day)){value in
                                AxisValueLabel(format:.dateTime.weekday())
                                
                            }
                        }
                        .frame(height: 200)
                        
                        Text("Detailed Daily Summary")
                            .font(.headline)
                    }
                    .padding()
                    .background(.ultraThinMaterial) // Gives the glass/card effect
                    VStack{}.padding()
                    
                    ScrollView{
                        VStack( spacing: 12){
                            ForEach(vm.forecast,id: \.dt){day in
                                let weatherAdvice = WeatherAdviceCategory.from(
                                    temp: day.temp.max,
                                    description: ""
                                )
                                
                                HStack{
                                    VStack(alignment: .leading,spacing: 4){
                                        let dateTime = DateFormatterUtils.formattedDate(from: day.dt,format: "EEEE, MMM d")
                                        
                                        Text(dateTime)
                                            .bold()
                                            .font(.title3)
                                        HStack{
                                            Text(weatherAdvice.adviceText)
                                        }
                                        
                                        HStack{
                                            let lowTemp = Int(day.temp.min)
                                            let highTemp = Int(day.temp.max)
                                            
                                            Text("Low: \(lowTemp)°C")
                                            Text("High: \(highTemp)°C")
                                            
                                        }
                                        .font(.caption)
                                    }
                                }
                            }
                        }
                        .frame(maxWidth: .infinity, alignment:.center)
                        .background(.ultraThinMaterial) // Gives the glass/card effect
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                }
                Spacer()
            }
            .frame(height: 700)
            .padding()
            .navigationTitle("Forecast")
        }
    }
}

#Preview {
    let vm = MainAppViewModel(context: ModelContext(ModelContainer.preview))
    ForecastView()
        .environmentObject(vm)
}
