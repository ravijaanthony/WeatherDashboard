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
    
    // MARK:  add local variables for this view
    
    var body: some View {
        VStack{
            //            Text("Image shows the information to be presented in this view")
            Text("Visited Places")
                .font(.largeTitle)
                .bold()
            
            List{
                ForEach(vm.visited,id:\.self){ visitedPlaces in
                    VStack{
                        Text(visitedPlaces.name)
                            .bold()
                            .font(.title2)
                        
                        VStack{
                            HStack{
                                Text("Lat: \(visitedPlaces.latitude)")
                                Text("Lon: \(visitedPlaces.longitude)")
                            }
                            HStack{
                                Text("\(visitedPlaces.lastUsedAt)")
                            }
                        }
                    }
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
            
            Spacer()
        }
        .frame(height: 600)
    }
}

#Preview {
    let vm = MainAppViewModel(context: ModelContext(ModelContainer.preview))
    VisitedPlacesView()
        .environmentObject(vm)
}
