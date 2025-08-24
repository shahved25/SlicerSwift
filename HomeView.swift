import SwiftUI

struct HomeView: View {
    @StateObject private var dataManager = TennisDataManager()
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 18) {
                    // Header
                    HeaderView()
                    
                    // Main Title Section
                    MainTitleView()
                    
                    // Stats Cards
                    StatsCardsView(userStats: dataManager.userStats)
                    
                    // This Week's Practice
                    ThisWeeksPracticeView(drills: dataManager.drills)
                    
                    // Your Progress
                    ProgressView(weeklyProgress: dataManager.weeklyProgress)
                    
                    Spacer(minLength: 100) // Space for tab bar
                }
                .padding(.horizontal, 16)
            }
            .navigationBarHidden(true)
            .background(Color.white)
        }
    }
}

struct HeaderView: View {
    var body: some View {
        HStack {
            Spacer()
            Text("Slicer")
                .font(.system(size: 20, weight: .semibold))
                .foregroundColor(.black)
            Spacer()
        }
        .padding(.top, 40)
        .padding(.bottom, 15)
        .background(Color.white)
    }
}

struct MainTitleView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack {
                Text("Hello Lily!")
                    .font(.system(size: 35, weight: .semibold))
                    .foregroundColor(Color(red: 0.06, green: 0.64, blue: 0.69))
                Spacer()
            }
            
            HStack {
                Text("Improve your tennis game at light speed")
                    .font(.system(size: 14))
                    .foregroundColor(.gray)
                Spacer()
            }
        }
        .padding(.horizontal, 16)
    }
}

struct StatsCardsView: View {
    let userStats: UserStats
    
    var body: some View {
        HStack(spacing: 10) {
            StatCard(
                title: "Average\nTechnique",
                value: "\(userStats.averageTechnique)",
                color: Color(red: 0.06, green: 0.64, blue: 0.69)
            )
            
            StatCard(
                title: "Average\nConsistency",
                value: "\(userStats.averageConsistency)",
                color: Color(red: 0.06, green: 0.64, blue: 0.69)
            )
            
            StatCard(
                title: "Overall",
                value: "\(userStats.overallScore)",
                color: Color.black
            )
        }
        .padding(.horizontal, 20)
    }
}

struct StatCard: View {
    let title: String
    let value: String
    let color: Color
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                VStack(alignment: .leading) {
                    Text(title)
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(color == Color.black ? .black : color)
                        .multilineTextAlignment(.leading)
                    
                    Text(value)
                        .font(.system(size: 28, weight: .semibold))
                        .foregroundColor(.black)
                }
                
                Spacer()
                
                Button(action: {}) {
                    Image(systemName: "info.circle")
                        .foregroundColor(.gray)
                        .font(.system(size: 16))
                }
            }
            
            Spacer()
        }
        .frame(height: 120)
        .padding(16)
        .background(Color.white)
        .overlay(
            RoundedRectangle(cornerRadius: 8)
                .stroke(Color(red: 0.88, green: 0.88, blue: 0.88), lineWidth: 1)
        )
    }
}

struct ThisWeeksPracticeView: View {
    let drills: [TennisDrill]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack {
                Text("This Week's Practice")
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundColor(.black)
                Spacer()
            }
            
            HStack {
                Text("Here are some drills to complete for today")
                    .font(.system(size: 14))
                    .foregroundColor(.gray)
                Spacer()
            }
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 16) {
                    ForEach(drills.prefix(3), id: \.name) { drill in
                        NavigationLink(destination: DrillDetailView(drill: drill)) {
                            DrillCard(drill: drill)
                        }
                        .buttonStyle(PlainButtonStyle())
                    }
                }
                .padding(.horizontal, 16)
            }
        }
        .padding(.horizontal, 19)
    }
}

struct DrillCard: View {
    let drill: TennisDrill
    
    var body: some View {
        VStack(spacing: 3) {
            Rectangle()
                .fill(Color.gray.opacity(0.3))
                .frame(width: 155, height: 154)
                .cornerRadius(8.685)
                .overlay(
                    Text("Tennis Image")
                        .foregroundColor(.gray)
                )
            
            Text(drill.name)
                .font(.system(size: 13, weight: .bold))
                .foregroundColor(Color(red: 0, green: 0.11, blue: 0.27))
                .frame(maxWidth: .infinity)
                .multilineTextAlignment(.center)
            
            Text(drill.shortDescription)
                .font(.system(size: 12, weight: .medium))
                .foregroundColor(Color(red: 0.53, green: 0.58, blue: 0.66))
                .frame(maxWidth: .infinity)
                .multilineTextAlignment(.center)
        }
        .frame(width: 155)
    }
}

struct ProgressView: View {
    let weeklyProgress: [WeeklyProgress]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 3) {
            HStack {
                Text("Your Progress")
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundColor(.black)
                Spacer()
            }
            
            HStack {
                Text("Track your progress over the weeks")
                    .font(.system(size: 14))
                    .foregroundColor(.gray)
                Spacer()
            }
            
            VStack(spacing: 0) {
                ForEach(weeklyProgress, id: \.weekOf) { progress in
                    HStack {
                        Text("Wk. of \(progress.weekOf)")
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundColor(.black)
                        
                        Spacer()
                        
                        ZStack {
                            Circle()
                                .fill(Color(red: 0.18, green: 0.50, blue: 0.39))
                                .frame(width: 21, height: 21)
                            
                            Text("\(progress.score)")
                                .font(.system(size: 11, weight: .semibold))
                                .foregroundColor(.white)
                        }
                    }
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                }
            }
        }
        .padding(.horizontal, 8)
    }
}

#Preview {
    HomeView()
}
