import SwiftUI

struct ContentView: View {
    @State private var selectedTab = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
            HomeView()
                .tabItem {
                    Image(systemName: "house")
                    Text("Home")
                }
                .tag(0)
            
            ChallengesView()
                .tabItem {
                    Image(systemName: "grid.fill")
                    Text("Challenges")
                }
                .tag(1)
            
            SavedDrillsView()
                .tabItem {
                    Image(systemName: "trophy")
                    Text("Results")
                }
                .tag(2)
        }
        .accentColor(Color(red: 0.18, green: 0.64, blue: 0.38))
    }
}

#Preview {
    ContentView()
}
