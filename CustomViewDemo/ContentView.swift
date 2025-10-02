import SwiftUI

struct ContentView: View {
    var body: some View {
        ScrollView(.horizontal, showsIndicators: true) {
            HStack {
                DayForecast(day: "Mon", high: 75, low: 55, isRainy: false)
                DayForecast(day: "Tue", high: 60, low: 45, isRainy: true)
                DayForecast(day: "Wed", high: 50, low: 35, isRainy: true)
                DayForecast(day: "Thu", high: 50, low: 35, isRainy: true)
                DayForecast(day: "Fri", high: 65, low: 55, isRainy: false)
                DayForecast(day: "Sat", high: 60, low: 45, isRainy: true)
                DayForecast(day: "Sun", high: 70, low: 50, isRainy: false)
            }
            .padding()
        }
    }
}

struct DayForecast: View {
    let day: String
    let high: Int
    let low: Int
    let isRainy: Bool
    
    var iconName: String {
        if (isRainy) {
            return "cloud.rain.fill"
        } else {
            return "sun.max.fill"
        }
    }
    
    var iconColor: Color {
        if (isRainy) {
            return Color.blue
        } else {
            return Color.yellow
        }
    }
    
    var body: some View {
        VStack {
            Text(day)
                .font(Font.largeTitle.bold())
            
            Image(systemName: iconName)
                .foregroundStyle(iconColor)
                .font(Font.largeTitle)
                .padding(4)
            
            Text("High: \(high)")
                .font(Font.headline)
            
            Text("Low: \(low)")
                .font(Font.headline)
                .foregroundStyle(Color.secondary)
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
