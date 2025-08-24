import SwiftUI

struct SavedDrillsView: View {
    @StateObject private var dataManager = TennisDataManager()
    @State private var showingNotification = false
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 65) {
                    // Header
                    SavedDrillsHeaderView {
                        showingNotification = true
                    }
                    
                    // Results Section
                    ResultsSection(results: dataManager.recentResults)
                    
                    // Previous Results Section
                    PreviousResultsSection(results: dataManager.recentResults)
                    
                    Spacer(minLength: 100) // Space for tab bar
                }
            }
            .navigationBarHidden(true)
            .background(Color.white)
        }
        .sheet(isPresented: $showingNotification) {
            CoachingInvitationView()
        }
    }
}

struct SavedDrillsHeaderView: View {
    let onProfileTap: () -> Void
    
    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Spacer()
                
                Text("Slicer")
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundColor(.black)
                
                Spacer()
                
                Button(action: onProfileTap) {
                    Circle()
                        .fill(Color.gray.opacity(0.3))
                        .frame(width: 24, height: 24)
                        .overlay(
                            Text("U")
                                .font(.system(size: 12, weight: .medium))
                                .foregroundColor(.black)
                        )
                }
            }
            .padding(.horizontal, 16)
            .padding(.top, 53)
            
            Rectangle()
                .fill(Color.black)
                .frame(height: 1)
                .padding(.top, 15)
        }
    }
}

struct ResultsSection: View {
    let results: [DrillResult]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 13) {
            VStack(alignment: .leading, spacing: 4) {
                Text("Results")
                    .font(.system(size: 30, weight: .semibold))
                    .foregroundColor(Color(red: 0.13, green: 0.41, blue: 0.29))
                
                Text("Check out the results")
                    .font(.system(size: 14))
                    .foregroundColor(.black.opacity(0.5))
                    .lineLimit(1)
                
                Text("This Week's Results")
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundColor(Color(red: 0.22, green: 0.22, blue: 0.22))
            }
            .padding(.horizontal, 16)
            
            // This Week's Results Cards
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 10) {
                    ResultCard(
                        drillName: "Forehand Consistency",
                        score: 80,
                        description: "50 Fhs",
                        timestamp: "8/22",
                        backgroundColor: Color(red: 0.18, green: 0.50, blue: 0.39)
                    )
                    
                    ResultCard(
                        drillName: "Backhand Consistency",
                        score: 80,
                        description: "50 Fhs",
                        timestamp: "8/22",
                        backgroundColor: Color(red: 0.06, green: 0.64, blue: 0.69)
                    )
                }
                .padding(.horizontal, 16)
            }
        }
    }
}

struct ResultCard: View {
    let drillName: String
    let score: Int
    let description: String
    let timestamp: String
    let backgroundColor: Color
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            // Card background with score circle
            ZStack(alignment: .topTrailing) {
                Rectangle()
                    .fill(backgroundColor)
                    .frame(width: 163, height: 94)
                    .cornerRadius(10)
                
                // Score circle
                Circle()
                    .fill(Color(red: 0.98, green: 0.97, blue: 0.95))
                    .frame(width: 35, height: 35)
                    .overlay(
                        Text("\(score)")
                            .font(.system(size: 16))
                            .foregroundColor(Color(red: 0.06, green: 0.64, blue: 0.69))
                    )
                    .offset(x: -10, y: 10)
            }
            .overlay(
                // Drill name
                VStack(alignment: .leading) {
                    Text(drillName)
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(.white)
                        .lineLimit(2)
                        .frame(width: 117, alignment: .leading)
                    
                    Spacer()
                }
                .padding(.leading, 12)
                .padding(.top, 12),
                alignment: .topLeading
            )
            
            // Bottom info
            HStack {
                Text(description)
                    .font(.system(size: 12))
                    .foregroundColor(.black.opacity(0.5))
                
                Spacer()
                
                Text(timestamp)
                    .font(.system(size: 12))
                    .foregroundColor(Color(red: 0.88, green: 0.88, blue: 0.88))
            }
            .padding(.horizontal, 12)
            .padding(.top, 8)
        }
        .frame(width: 176, height: 110)
    }
}

struct PreviousResultsSection: View {
    let results: [DrillResult]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Previous Results")
                .font(.system(size: 20, weight: .semibold))
                .foregroundColor(Color(red: 0.22, green: 0.22, blue: 0.22))
                .padding(.horizontal, 16)
            
            VStack(spacing: 5) {
                PreviousResultCard(
                    drillName: "Forehand Consistency",
                    score: 80,
                    description: "50 Fhs",
                    timestamp: "8/22",
                    backgroundColor: Color(red: 0.06, green: 0.64, blue: 0.69)
                )
                
                PreviousResultCard(
                    drillName: "Forehand Consistency",
                    score: 80,
                    description: "50 Fhs",
                    timestamp: "8/22",
                    backgroundColor: Color(red: 0.06, green: 0.64, blue: 0.69)
                )
            }
            .padding(.horizontal, 16)
        }
    }
}

struct PreviousResultCard: View {
    let drillName: String
    let score: Int
    let description: String
    let timestamp: String
    let backgroundColor: Color
    
    var body: some View {
        HStack(alignment: .top, spacing: 0) {
            // Card content
            VStack(alignment: .leading, spacing: 0) {
                ZStack(alignment: .topTrailing) {
                    Rectangle()
                        .fill(backgroundColor)
                        .frame(width: 163, height: 94)
                        .cornerRadius(10)
                    
                    // Delete button
                    Button(action: {}) {
                        Image(systemName: "trash")
                            .font(.system(size: 12))
                            .foregroundColor(.black)
                            .frame(width: 24, height: 24)
                    }
                    .offset(x: -8, y: 8)
                    
                    // Score circle
                    Circle()
                        .fill(Color(red: 0.98, green: 0.97, blue: 0.95))
                        .frame(width: 35, height: 35)
                        .overlay(
                            Text("\(score)")
                                .font(.system(size: 16))
                                .foregroundColor(Color(red: 0.06, green: 0.64, blue: 0.69))
                        )
                        .offset(x: -40, y: 10)
                }
                .overlay(
                    VStack(alignment: .leading) {
                        Text(drillName)
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundColor(.white)
                            .lineLimit(2)
                        
                        Spacer()
                    }
                    .padding(.leading, 12)
                    .padding(.top, 12)
                    .frame(width: 117, alignment: .leading),
                    alignment: .topLeading
                )
                
                HStack {
                    Text(description)
                        .font(.system(size: 12))
                        .foregroundColor(.black.opacity(0.5))
                    
                    Spacer()
                    
                    Text(timestamp)
                        .font(.system(size: 12))
                        .foregroundColor(Color(red: 0.88, green: 0.88, blue: 0.88))
                }
                .padding(.horizontal, 12)
                .padding(.top, 8)
            }
            .frame(width: 176, height: 110)
        }
    }
}

#Preview {
    SavedDrillsView()
}
