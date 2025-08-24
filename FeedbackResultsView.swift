import SwiftUI

struct FeedbackResultsView: View {
    let drill: TennisDrill
    @Environment(\.presentationMode) var presentationMode
    @State private var showAnalysisDetail = false
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 0) {
                    // Header
                    FeedbackHeaderView {
                        presentationMode.wrappedValue.dismiss()
                    }
                    
                    // Main Results Content
                    VStack(spacing: 35) {
                        // Title and Stats Cards
                        ResultsTitleView(drill: drill)
                        
                        // Performance Cards Grid
                        PerformanceCardsGrid()
                        
                        // Key Feedback Section
                        KeyFeedbackSection()
                    }
                    .padding(.top, 23)
                    
                    Spacer(minLength: 50)
                    
                    // Analysis Button
                    AnalysisButtonView {
                        showAnalysisDetail.toggle()
                    }
                }
            }
            .navigationBarHidden(true)
            .background(Color.white)
        }
        .sheet(isPresented: $showAnalysisDetail) {
            AnalysisDetailView(drill: drill)
        }
    }
}

struct FeedbackHeaderView: View {
    let onBack: () -> Void
    
    var body: some View {
        HStack {
            Button(action: onBack) {
                Image(systemName: "chevron.left")
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(Color(red: 0, green: 0.11, blue: 0.27))
                    .frame(width: 38, height: 38)
                    .background(Color.white)
                    .cornerRadius(5)
            }
            
            Spacer()
        }
        .padding(.horizontal, 16)
        .padding(.top, 27)
    }
}

struct ResultsTitleView: View {
    let drill: TennisDrill
    
    var body: some View {
        VStack(alignment: .leading, spacing: 13) {
            HStack {
                VStack(alignment: .leading, spacing: 6) {
                    Text("Forehand Consistency")
                        .font(.system(size: 30, weight: .semibold))
                        .foregroundColor(Color(red: 0.18, green: 0.50, blue: 0.39))
                    
                    Text("Let's see you you did")
                        .font(.system(size: 14))
                        .foregroundColor(.black.opacity(0.5))
                        .lineLimit(1)
                }
                
                Spacer()
                
                Text("Timestamp")
                    .font(.system(size: 14))
                    .foregroundColor(.black.opacity(0.5))
                    .frame(width: 157, alignment: .trailing)
            }
        }
        .padding(.horizontal, 16)
    }
}

struct PerformanceCardsGrid: View {
    var body: some View {
        VStack(spacing: 16) {
            HStack(spacing: 19) {
                PerformanceCard(
                    title: "Technique Accuracy",
                    value: "70",
                    change: "+10% / last time"
                )
                
                PerformanceCard(
                    title: "Consistency",
                    value: "80",
                    change: "+10% / last time"
                )
            }
            
            HStack(spacing: 19) {
                PerformanceCard(
                    title: "Swing Speed (s)",
                    value: "2.0",
                    change: "-8% / last time"
                )
                
                PerformanceCard(
                    title: "Restarts",
                    value: "2",
                    change: "+0% / last time"
                )
            }
        }
        .padding(.horizontal, 16)
    }
}

struct PerformanceCard: View {
    let title: String
    let value: String
    let change: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(.black)
            
            Text(value)
                .font(.system(size: 28, weight: .semibold))
                .foregroundColor(.black)
            
            Text(change)
                .font(.system(size: 12, weight: .medium))
                .foregroundColor(Color(red: 0.51, green: 0.51, blue: 0.51))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .background(Color.white)
        .overlay(
            RoundedRectangle(cornerRadius: 8)
                .stroke(Color(red: 0.88, green: 0.88, blue: 0.88), lineWidth: 1)
        )
    }
}

struct KeyFeedbackSection: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 1) {
            // Title with decorative lines
            HStack {
                Rectangle()
                    .fill(Color(red: 0.77, green: 0.85, blue: 0.94))
                    .frame(height: 3)
                    .frame(maxWidth: 100)
                
                Text("Key Feedback")
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundColor(.black)
                    .padding(.horizontal, 18)
                
                Rectangle()
                    .fill(Color(red: 0.94, green: 0.91, blue: 0.87))
                    .frame(height: 3)
                    .frame(maxWidth: 100)
            }
            .padding(.horizontal, 18)
            
            // Feedback Items
            VStack(spacing: 19) {
                FeedbackItem(
                    title: "Take Back",
                    feedback: "Right Foot: Bring you foot out further"
                )
                
                FeedbackItem(
                    title: "Contact Point",
                    feedback: "Right Foot: Bring you foot out further"
                )
                
                FeedbackItem(
                    title: "Follow Through",
                    feedback: "Right Foot: Bring you foot out further"
                )
            }
            .padding(.horizontal, 17)
            .padding(.top, 4)
        }
    }
}

struct FeedbackItem: View {
    let title: String
    let feedback: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 1) {
            Text(title)
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(.black.opacity(0.9))
                .lineLimit(1)
            
            Text(feedback)
                .font(.system(size: 14))
                .foregroundColor(.black.opacity(0.5))
                .lineLimit(6)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

struct AnalysisButtonView: View {
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            HStack {
                Image(systemName: "chevron.up")
                    .font(.system(size: 20, weight: .medium))
                    .foregroundColor(.white)
                
                Text("Analysis")
                    .font(.system(size: 24, weight: .semibold))
                    .foregroundColor(Color(red: 0.98, green: 0.97, blue: 0.95))
                
                Image(systemName: "chevron.up")
                    .font(.system(size: 20, weight: .medium))
                    .foregroundColor(.white)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 11)
            .background(Color(red: 0.18, green: 0.50, blue: 0.39))
            .cornerRadius(30, corners: [.topLeft, .topRight])
        }
    }
}

// Analysis Detail View (Modal)
struct AnalysisDetailView: View {
    let drill: TennisDrill
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        VStack(spacing: 0) {
            // Image and Feedback Slides
            ScrollView {
                VStack(spacing: 0) {
                    // Tennis action image
                    Rectangle()
                        .fill(Color.gray.opacity(0.2))
                        .frame(width: 316, height: 506)
                        .cornerRadius(8.685)
                        .overlay(
                            VStack {
                                Image(systemName: "figure.tennis")
                                    .font(.system(size: 60))
                                    .foregroundColor(.gray)
                                Text("Analysis Video")
                                    .font(.system(size: 16))
                                    .foregroundColor(.gray)
                            }
                        )
                        .padding(.top, 4)
                    
                    // Feedback slides
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 10) {
                            FeedbackSlide(
                                title: "Takeback",
                                feedback: "Right Foot: Bring you foot out further\nRight Hip: Bring you hip out right\nRight Foot: Bring you foot out further\nRight Hip: Bring you hip out right"
                            )
                            
                            FeedbackSlide(
                                title: "Contact Point",
                                feedback: "Right Foot: Bring you foot out further\nRight Hip: Bring you hip out right\nRight Foot: Bring you foot out further\nRight Hip: Bring you hip out right"
                            )
                            
                            FeedbackSlide(
                                title: "Follow Through",
                                feedback: "Right Foot: Bring you foot out further\nRight Hip: Bring you hip out right\nRight Foot: Bring you foot out further\nRight Hip: Bring you hip out right"
                            )
                        }
                        .padding(.horizontal, 28)
                    }
                    .padding(.top, 30)
                }
            }
        }
        .background(Color(red: 0.18, green: 0.50, blue: 0.39))
        .cornerRadius(40, corners: [.topLeft, .topRight])
    }
}

struct FeedbackSlide: View {
    let title: String
    let feedback: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(.black.opacity(0.9))
                .lineLimit(1)
            
            Text(feedback)
                .font(.system(size: 14))
                .foregroundColor(.black.opacity(0.5))
                .fixedSize(horizontal: false, vertical: true)
            
            Spacer()
        }
        .frame(width: 300, height: 135)
        .padding(.leading, 28)
        .padding(.top, 14)
        .background(Color(red: 0.96, green: 0.96, blue: 0.96))
        .cornerRadius(13)
    }
}

// Extension for corner radius
extension View {
    func cornerRadius(_ radius: CGFloat, corners: UIRectCorner) -> some View {
        clipShape(RoundedCorner(radius: radius, corners: corners))
    }
}

struct RoundedCorner: Shape {
    var radius: CGFloat = .infinity
    var corners: UIRectCorner = .allCorners

    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(
            roundedRect: rect,
            byRoundingCorners: corners,
            cornerRadii: CGSize(width: radius, height: radius)
        )
        return Path(path.cgPath)
    }
}

#Preview {
    FeedbackResultsView(drill: TennisDrill(
        name: "Forehand Accuracy",
        shortDescription: "1 FH",
        longDescription: "Build your forehand accuracy by focusing on technique and recovering after each hit",
        imageName: "tennis-forehand",
        type: .forehand,
        difficulty: "Beginner"
    ))
}
