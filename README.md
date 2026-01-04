# Weather Dashboard 🌦️

A modern, feature-rich iOS weather application built with SwiftUI and SwiftData that provides current weather conditions, 8-day forecasts, interactive maps with tourist attractions, and location management.

## ✨ Features

### 🌡️ Current Weather
- Real-time weather data for any location worldwide
- Temperature display with feels-like information
- Detailed weather metrics including:
  - Atmospheric pressure
  - Humidity levels
  - Sunrise and sunset times
  - Wind speed and direction
  - UV index
  - Visibility
- Smart weather advice based on current conditions
- Beautiful gradient UI with glassmorphism effects

### 📅 8-Day Forecast
- Extended weather forecast with daily summaries
- Interactive bar chart visualization showing daily highs and lows
- Temperature categorization (cold, cool, warm, hot)
- Detailed daily breakdown with weather advice
- Scrollable list view for easy navigation

### 🗺️ Interactive Map
- Hybrid map view with realistic elevation
- Top tourist attractions and points of interest (POIs) for each location
- Custom annotation markers with tap-to-zoom functionality
- Context menu integration to search attractions on Google
- List view of all POIs with quick navigation
- Automatic camera positioning to fit all points of interest

### 📍 Location Management
- Search for any city or location worldwide
- Persistent storage of visited places using SwiftData
- Automatic saving of search history
- Quick access to recently visited locations
- Sort by most recent usage
- Swipe-to-delete functionality
- Location coordinates display
- Last accessed timestamp for each location

## 📱 Screenshots

<!-- Add screenshots here when available -->

## 🛠️ Technologies Used

- **SwiftUI** - Modern declarative UI framework
- **SwiftData** - Apple's data persistence framework
- **MapKit** - Interactive maps and location services
- **Charts** - Native chart visualization
- **Combine** - Reactive programming framework
- **URLSession** - Networking for API calls
- **CoreLocation** - Location services and geocoding

## 📋 Requirements

- iOS 17.0+
- Xcode 15.0+
- Swift 5.9+
- OpenWeatherMap API key

## 🚀 Getting Started

### Installation

1. Clone the repository:
```bash
git clone https://github.com/ravijaanthony/WeatherDashboard.git
cd WeatherDashboard
```

2. Open the project in Xcode:
   - Open Xcode
   - Select "Open a project or file"
   - Navigate to the WeatherDashboard directory
   - Select any .swift file to open the project
   - Xcode will automatically create the necessary project structure

3. Configure your API key:
   - Sign up for a free API key at [OpenWeatherMap](https://openweathermap.org/api)
   - Open `ViewModel/WeatherService.swift`
   - Replace the `apiKey` value with your own API key:
   ```swift
   private let apiKey = "YOUR_API_KEY_HERE"
   ```
   - **Important:** Never commit your API key to version control. Consider using environment variables or a gitignored configuration file for production use.

4. Build and run the project:
   - Select your target device or simulator
   - Press `Cmd + R` or click the Run button

## 📖 Usage

### Searching for a Location
1. Enter a city name or location in the search bar at the top
2. Tap the search button or press Return
3. The app will load weather data and tourist attractions for that location

### Viewing Current Weather
- The "Now" tab displays current weather conditions
- Scroll to see detailed metrics and weather advice
- The gradient background adapts to the weather conditions

### Checking the Forecast
- Switch to the "Forecast" tab
- View the interactive chart showing temperature trends
- Scroll down for detailed daily summaries

### Exploring Maps
- Navigate to the "Map" tab
- Tap on POI markers to zoom in
- Long-press or use context menu to search attractions on Google
- Tap items in the list to center the map on that location

### Managing Saved Locations
- Visit the "Saved" tab to see all previously searched locations
- Tap a location to load its weather data
- Swipe left to delete a location from history
- Long-press to search the location on Google

## 🏗️ Project Structure

```
WeatherDashboard/
├── Model/
│   ├── Place.swift                    # SwiftData model for saved locations
│   └── WeatherResponse.swift          # Weather API response models
├── View/
│   ├── NavBarView.swift              # Main navigation and tab bar
│   ├── CurrentWeatherView.swift      # Current weather display
│   ├── ForecastView.swift            # Forecast chart and list
│   ├── MapView.swift                 # Interactive map with POIs
│   └── VisitedPlacesView.swift       # Saved locations list
├── ViewModel/
│   ├── MainAppViewModel.swift        # Main app state and logic
│   ├── WeatherService.swift          # Weather API service
│   └── LocationManager.swift         # Location and geocoding service
├── Utility/
│   ├── DateFormatter.swift           # Date formatting utilities
│   ├── WeatherAdviceCategory.swift   # Weather advice logic
│   ├── WeatherMapError.swift         # Error handling
│   └── PreviewHelper.swift           # SwiftUI preview helpers
├── Assets.xcassets/                  # App icons and images
└── WeatherDashboardTemplateApp.swift # App entry point
```

## 🌐 API Information

This app uses the [OpenWeatherMap One Call API 3.0](https://openweathermap.org/api/one-call-3) to fetch weather data.

**API Features Used:**
- Current weather data
- 8-day daily forecast
- Temperature, humidity, pressure, wind data
- Weather conditions and descriptions
- Sunrise/sunset times

**Rate Limits:**
- Free tier: 1,000 calls/day
- Response format: JSON
- Units: Metric (Celsius)

## 🔧 Configuration

### SwiftData
The app uses SwiftData for persistent storage with two main models:
- `Place`: Stores location information and metadata
- `AnnotationModel`: Stores points of interest data

The data is persisted on-disk and survives app restarts.

### Location Services
The app requires location permissions for:
- Map functionality
- User location display
- Geocoding addresses

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request. For major changes, please open an issue first to discuss what you would like to change.

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📝 License

This project is available for educational and personal use. Please check with the repository owner for commercial usage rights.

## 👏 Acknowledgments

- **OpenWeatherMap** for providing the weather API
- **Apple** for SwiftUI, SwiftData, and MapKit frameworks
- Created by **girish lukka** (October 18, 2025)
- Maintained by the community

## 📧 Contact

For questions or feedback, please open an issue on GitHub.

---

**Note:** Remember to never commit your API keys to version control. Use environment variables or configuration files that are gitignored for sensitive information.