//
//  MapView.swift
//  WeatherDashboardTemplate
//
//  Created by girish lukka on 18/10/2025.
//

import SwiftData
import SwiftUI
import MapKit

struct MapView: View {
    @EnvironmentObject var vm: MainAppViewModel
    @Environment(\.openURL) var openURL
    
    private var locations: [AnnotationModel] = []
    
    let locationManager = CLLocationManager()
    
    @State private var cameraPosition: MapCameraPosition = .automatic
    
    // cameraDistance 0.5Km (500m)
    @State private var cameraDistance: CLLocationDistance = 500
    
    // MARK:  add other necessary variables
    var body: some View {
        VStack {
            VStack {
                Map(position: $cameraPosition) {
                    
                    ForEach(vm.pois) { poi in
                        Annotation(
                            poi.name,
                            coordinate: CLLocationCoordinate2D(
                                latitude: poi.latitude,
                                longitude: poi.longitude
                            ),
                            anchor: .center) {
                                Image(systemName: "mappin.circle.fill")
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .foregroundStyle(.white)
                                    .frame(width: 30, height: 30)
                                    .padding(7)
                                    .background(.red.gradient, in: .circle)
                                    .contextMenu {
                                        Button("Show in Google",systemImage: "magnifyingglass") {
                                            toGoogle(query: poi.name)
                                        }
                                    }
                                // zoom out 500m function
                                    .onTapGesture {
                                        zoomFunc(poi: poi)
                                    }
                            }
                    }
                }
                .mapControls {
                    MapUserLocationButton()
                    MapCompass()
                    MapPitchToggle()
                    MapScaleView()
                }
                // shift + option = 3d view
                // shift + cmd = zoom in/out
                .mapStyle(.hybrid(elevation: .realistic))
                .onChange(of: vm.pois){
                    cameraPos()
                }
                .onAppear {
                    locationManager.requestWhenInUseAuthorization()
                    cameraPos()
                }
            }
            .frame(height:400)
            
            HStack{
                Text("Top \(vm.pois.count) Tourist Attractions in \(vm.activePlaceName)")
                    .multilineTextAlignment(.center)
            }
            .foregroundStyle(.white)
            .multilineTextAlignment(.center)
            .frame(maxWidth: .infinity) // stretch edge to edge
            .padding(.vertical, 12)
            .background(Color.teal)
            .font(.callout.bold())
            
            VStack{
                List(vm.pois, id: \.self) { v in
                    HStack{
                        Image(systemName: "mappin.circle")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .foregroundStyle(.white)
                            .frame(width: 20, height: 20)
                            .background(.red.gradient, in: .circle)
                        
                        Text(v.name)
                    }
                    // zoom to location on tap
                    .onTapGesture {
                        centerPOI(poi: v)
                    }
                }
                .listStyle(.plain)
                .scrollContentBackground(.hidden)
                //Image("map")
                // .resizable()
            }
            .frame(height: 300)
        }
        .frame(height: 800)
    }
    
    // open in a web page
    func toGoogle(query:String){
        if let url = URL(string:"https://www.google.com/search?q=\(query)") {
            openURL(url)
        }
    }
    
    func cameraPos(){
        guard !vm.pois.isEmpty else {
            if  vm.mapRegion.center.latitude != 0 || vm.mapRegion.center.longitude != 0 {
                withAnimation{
                    cameraPosition = .region(vm.mapRegion)
                }
            }
            return
        }
        
        if let region = regionThatFitsBounds(pois: vm.pois) {
            withAnimation {
                cameraPosition = .region(region)
            }
        }
    }
    
    func regionThatFitsBounds(pois: [AnnotationModel] ) -> MKCoordinateRegion? {
        var coord = pois.map{CLLocationCoordinate2D(
            latitude: $0.latitude,
            longitude: $0.longitude
        )}
        
        coord.append(vm.mapRegion.center)
        
        // getting the min and max coordinates to center
        let minLat = coord.map(\.latitude).min() ?? 0
        let maxLat = coord.map(\.latitude).max() ?? 0
        let minLon = coord.map(\.longitude).min() ?? 0
        let maxLon = coord.map(\.longitude).max() ?? 0
        
        let center = CLLocationCoordinate2D(
            latitude: (minLat + maxLat) / 2,
            longitude: (minLon + maxLon) / 2
        )
        
        let latSpan = max((maxLat - minLat) * 1.0, 0.01)
        let lonSpan = max((maxLon - minLon) * 1.0, 0.01)
        
        // Zoom out
        let span = MKCoordinateSpan(
            latitudeDelta: latSpan,
            longitudeDelta: lonSpan
        )
        
        return MKCoordinateRegion(center: center, span: span)
    }
    
    func zoomFunc(poi:AnnotationModel){
        let coord = CLLocationCoordinate2D(
            latitude: poi.latitude,
            longitude: poi.longitude
        )
        
        withAnimation{
            cameraPosition = .region(MKCoordinateRegion(
                center: coord,
                latitudinalMeters: 500,
                longitudinalMeters: 500
            ))
        }
    }
    
    func centerPOI(poi:AnnotationModel){
        let coord = CLLocationCoordinate2D(
            latitude: poi.latitude,
            longitude: poi.longitude
        )
        
        withAnimation{
            cameraPosition = .region(MKCoordinateRegion(
                center: coord,
                span: MKCoordinateSpan(
                    latitudeDelta: 0.01,
                    longitudeDelta: 0.01)
            ))
        }
    }
}


#Preview {
    let vm = MainAppViewModel(context: ModelContext(ModelContainer.preview))
    MapView()
        .environmentObject(vm)
}
