//
//  VisitedPLacesView.swift
//  WeatherDashboardTemplate
//
//  Created by girish lukka on 18/10/2025.
//

import SwiftUI
import SwiftData


struct VisitedPlacesView: View {
    @EnvironmentObject var vm: MainAppViewModel
    @Environment(\.modelContext) private var context // Not used in body, but kept for completeness
    @Environment(\.openURL) private var openURL
    
    // MARK:  add local variables for this view
    @State private var confirmationAlert = false
    @State private var selectedPOI: Place?
    
    var body: some View {
        ZStack{
            LinearGradient(
                colors: [.blue, .purple],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            VStack(alignment: .leading) {
                Text("Visited Places")
                    .font(.largeTitle)
                    .bold()
                
                List{
                    ForEach(vm.visited,id:\.self){ visitedPlaces in
                        VStack(alignment: .leading){
                            Text(visitedPlaces.name)
                                .bold()
                                .font(.title2)
                            
                            VStack(alignment: .leading){
                                HStack{
                                    Text("Lat: \(visitedPlaces.latitude)")
                                    Text("Lon: \(visitedPlaces.longitude)")
                                }
                                HStack{
                                    Text("\(visitedPlaces.lastUsedAt)")
                                }
                            }
                        }
                        .contentShape(Rectangle())
                        .onTapGesture {
                            selectedPOI = visitedPlaces
                            Task{
                                await vm.loadLocation(fromPlace: visitedPlaces)
                                confirmationAlert = true
                            }
                        }
                        .onLongPressGesture{ toGoogle(query: visitedPlaces.name) }
                    }
                    .onDelete{indexSet in
                        indexSet.forEach{ value in
                            let deleteData = vm.visited[value]
                            vm.delete(place: deleteData)
                        }
                    }
                }
                //                        Spacer()
                //                        Image("places")
                //                            .resizable()
                .scrollContentBackground(.hidden)
                Spacer()
                
            }
        }
        .frame(height: 600)
        
        // Confirmation alert
        .alert("Location Loaded!",isPresented: $confirmationAlert) {
            Button("OK") {
                vm.selectedTab = 0 // direct to "Now"
            }
        } message: {
            Text("Loaded location for \(selectedPOI?.name ?? "No Location")")
        }
    }
    
    // open in a web page
    func toGoogle(query:String){
        if let url = URL(string:"https://www.google.com/search?q=\(query)") {
            openURL(url)
        }
    }
    
}

#Preview {
    let vm = MainAppViewModel(context: ModelContext(ModelContainer.preview))
    VisitedPlacesView()
        .environmentObject(vm)
}
