import SwiftUI

struct ChallengesView: View {
    @StateObject private var dataManager = TennisDataManager()
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 18) {
                    // Header with Search
                    ChallengesHeaderView()
                    
                    // Weekly Challenges Section
                    WeeklyChallengesView(drills: dataManager.drills)
                    
                    // All Drills Section
                    AllDrillsView(drills: dataManager.drills)
                    
                    Spacer(minLength: 100) // Space for tab bar
                }
            }
            .navigationBarHidden(true)
            .background(Color.white)
        }
    }
}

struct ChallengesHeaderView: View {
    @State private var searchText = ""
    
    var body: some View {
        VStack(spacing: 31) {
            // Top navigation
            HStack {
                Spacer()
                
                Text("Slicer")
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundColor(.black)
                
                Spacer()
                
                Button(action: {}) {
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
            .padding(.top, 54)
            
            // Search Bar
            HStack {
                TextField("Search", text: $searchText)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(Color(red: 0, green: 0.11, blue: 0.27))
                    .padding(.horizontal, 21)
                    .padding(.vertical, 16)
            }
            .background(Color.white)
            .overlay(
                RoundedRectangle(cornerRadius: 8.685)
                    .stroke(Color(red: 0, green: 0.11, blue: 0.27).opacity(0.22), lineWidth: 0.868)
            )
        }
        .padding(.horizontal, 26)
    }
}

struct WeeklyChallengesView: View {
    let drills: [TennisDrill]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            // Section Header
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text("Weekly Challenges")
                        .font(.system(size: 30, weight: .semibold))
                        .foregroundColor(Color(red: 0.13, green: 0.41, blue: 0.29))
                    Spacer()
                }
                
                HStack {
                    Text("See what's in store for today")
                        .font(.system(size: 14))
                        .foregroundColor(.gray)
                    Spacer()
                }
            }
            .padding(.horizontal, 19)
            
            // Challenge Cards Grid
            HStack(spacing: 16) {
                WeeklyChallengeCard(
                    drill: drills[0],
                    imageName: "tennis-forehand-action"
                )
                
                WeeklyChallengeCard(
                    drill: drills[1],
                    imageName: "tennis-backhand-action"
                )
            }
            .padding(.horizontal, 19)
        }
    }
}

struct WeeklyChallengeCard: View {
    let drill: TennisDrill
    let imageName: String
    
    var body: some View {
        NavigationLink(destination: DrillDetailView(drill: drill)) {
            VStack(spacing: 3) {
                Rectangle()
                    .fill(Color.gray.opacity(0.2))
                    .frame(height: 154)
                    .cornerRadius(8.685)
                    .overlay(
                        Text("Tennis Action")
                            .font(.system(size: 12))
                            .foregroundColor(.gray)
                    )
                
                Text(drill.name)
                    .font(.system(size: 13, weight: .bold))
                    .foregroundColor(Color(red: 0, green: 0.11, blue: 0.27))
                    .multilineTextAlignment(.center)
                
                Text(drill.shortDescription)
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(Color(red: 0.53, green: 0.58, blue: 0.66))
                    .multilineTextAlignment(.center)
            }
        }
        .buttonStyle(PlainButtonStyle())
    }
}

struct AllDrillsView: View {
    let drills: [TennisDrill]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            // Section Header
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text("All Drills")
                        .font(.system(size: 30, weight: .semibold))
                        .foregroundColor(Color(red: 0.13, green: 0.41, blue: 0.29))
                    Spacer()
                }
                
                HStack {
                    Text("Pick your practice")
                        .font(.system(size: 14))
                        .foregroundColor(.gray)
                    Spacer()
                }
            }
            .padding(.horizontal, 19)
            
            // All Drills Grid
            HStack(spacing: 16) {
                AllDrillCard(
                    drill: drills[0],
                    backgroundColor: Color(red: 0.27, green: 0.35, blue: 0.69)
                )
                
                AllDrillCard(
                    drill: drills[1],
                    backgroundColor: Color(red: 0.20, green: 0.29, blue: 0.18)
                )
            }
            .padding(.horizontal, 19)
        }
    }
}

struct AllDrillCard: View {
    let drill: TennisDrill
    let backgroundColor: Color
    
    var body: some View {
        NavigationLink(destination: DrillDetailView(drill: drill)) {
            VStack(spacing: 3) {
                Rectangle()
                    .fill(backgroundColor)
                    .frame(height: 154)
                    .cornerRadius(8.685)
                    .overlay(
                        VStack {
                            Spacer()
                            HStack {
                                Spacer()
                                Circle()
                                    .fill(Color.white)
                                    .frame(width: 20, height: 20)
                                    .overlay(
                                        Image(systemName: "play.fill")
                                            .font(.system(size: 8))
                                            .foregroundColor(.black)
                                    )
                            }
                            .padding(.trailing, 8)
                            .padding(.bottom, 8)
                        }
                    )
                
                Text(drill.name)
                    .font(.system(size: 13, weight: .bold))
                    .foregroundColor(Color(red: 0, green: 0.11, blue: 0.27))
                    .multilineTextAlignment(.center)
                
                Text(drill.shortDescription)
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(Color(red: 0.53, green: 0.58, blue: 0.66))
                    .multilineTextAlignment(.center)
            }
        }
        .buttonStyle(PlainButtonStyle())
    }
}

#Preview {
    ChallengesView()
}