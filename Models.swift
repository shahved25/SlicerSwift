import SwiftUI
import Foundation

// MARK: - User Progress Data
struct UserStats {
    let averageTechnique: Int
    let averageConsistency: Int
    let overallScore: Int
}

struct WeeklyProgress {
    let weekOf: String
    let score: Int
}

// MARK: - Tennis Drill Data
struct TennisDrill: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let shortDescription: String
    let longDescription: String
    let imageName: String
    let type: DrillType
    let difficulty: String
}

enum DrillType: String, CaseIterable {
    case forehand = "Forehand"
    case backhand = "Backhand"
    case serve = "Serve"
    case volley = "Volley"
}

// MARK: - Analysis Results
struct DrillResult: Identifiable {
    let id = UUID()
    let drill: TennisDrill
    let date: Date
    let techniqueAccuracy: Int
    let consistency: Int
    let swingSpeed: Double
    let restarts: Int
    let overallScore: Int
    let feedback: [AnalysisFeedback]
}

struct AnalysisFeedback {
    let category: String
    let advice: String
}

// MARK: - Sample Data
class TennisDataManager: ObservableObject {
    @Published var userStats = UserStats(
        averageTechnique: 80,
        averageConsistency: 70,
        overallScore: 92
    )
    
    @Published var weeklyProgress = [
        WeeklyProgress(weekOf: "10/14", score: 50),
        WeeklyProgress(weekOf: "10/7", score: 40),
        WeeklyProgress(weekOf: "9/30", score: 39),
        WeeklyProgress(weekOf: "9/23", score: 78)
    ]
    
    @Published var drills = [
        TennisDrill(
            name: "Forehand Accuracy",
            shortDescription: "1 FH",
            longDescription: "Build your forehand accuracy by focusing on technique and recovering after each hit",
            imageName: "tennis-forehand",
            type: .forehand,
            difficulty: "Beginner"
        ),
        TennisDrill(
            name: "Backhand Consistency",
            shortDescription: "10 BH",
            longDescription: "Improve your backhand consistency with repetitive practice drills",
            imageName: "tennis-backhand",
            type: .backhand,
            difficulty: "Intermediate"
        ),
        TennisDrill(
            name: "Turkey",
            shortDescription: "24 showcases",
            longDescription: "Advanced drill combining multiple shot types",
            imageName: "tennis-turkey",
            type: .forehand,
            difficulty: "Advanced"
        )
    ]
    
    @Published var recentResults = [
        DrillResult(
            drill: TennisDrill(
                name: "Forehand Consistency",
                shortDescription: "50 FHs",
                longDescription: "Build your forehand consistency by focusing on technique and recovering after each hit",
                imageName: "tennis-forehand",
                type: .forehand,
                difficulty: "Intermediate"
            ),
            date: Date(),
            techniqueAccuracy: 70,
            consistency: 80,
            swingSpeed: 2.0,
            restarts: 2,
            overallScore: 80,
            feedback: [
                AnalysisFeedback(category: "Take Back", advice: "Right Foot: Bring you foot out further"),
                AnalysisFeedback(category: "Contact Point", advice: "Right Foot: Bring you foot out further"),
                AnalysisFeedback(category: "Follow Through", advice: "Right Foot: Bring you foot out further")
            ]
        )
    ]
}
