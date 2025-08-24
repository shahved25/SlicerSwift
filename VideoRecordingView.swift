import SwiftUI

struct VideoRecordingView: View {
    let drill: TennisDrill
    @Environment(\.presentationMode) var presentationMode
    @State private var recordingPhase: RecordingPhase = .setup
    @State private var showResults = false
    
    enum RecordingPhase {
        case setup
        case recording
        case analyzing
        case complete
    }
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            switch recordingPhase {
            case .setup:
                SetupRecordingView(drill: drill) {
                    startRecording()
                } onBack: {
                    presentationMode.wrappedValue.dismiss()
                }
                
            case .recording:
                RecordingInProgressView(drill: drill) {
                    completeRecording()
                }
                
            case .analyzing:
                AnalyzingView()
                
            case .complete:
                EmptyView()
            }
        }
        .sheet(isPresented: $showResults) {
            FeedbackResultsView(drill: drill)
        }
    }
    
    private func startRecording() {
        recordingPhase = .recording
    }
    
    private func completeRecording() {
        recordingPhase = .analyzing
        
        // Simulate analysis time
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            recordingPhase = .complete
            showResults = true
        }
    }
}

struct SetupRecordingView: View {
    let drill: TennisDrill
    let onStart: () -> Void
    let onBack: () -> Void
    
    var body: some View {
        VStack {
            // Back button
            HStack {
                Button(action: onBack) {
                    HStack {
                        Text("Back")
                            .font(.system(size: 14, weight: .bold))
                            .foregroundColor(Color.black)
                    }
                    .padding(.horizontal, 15)
                    .padding(.vertical, 8)
                    .background(Color.white)
                    .cornerRadius(26.61)
                }
                
                Spacer()
            }
            .padding(.horizontal, 21)
            .padding(.top, 41)
            
            Spacer()
            
            // Instructions
            VStack(spacing: 30) {
                Text("TWO OPTIONS")
                    .font(.system(size: 24, weight: .bold))
                    .foregroundColor(.black)
                
                Text("FOR A DRILL RECORDING")
                    .font(.system(size: 16))
                    .foregroundColor(.black)
                
                // Home vs Court options
                VStack(spacing: 40) {
                    RecordingOptionCard(
                        title: "HOME",
                        subtitle: "WITHOUT BALL",
                        backgroundColor: Color(red: 0.18, green: 0.50, blue: 0.39),
                        isSelected: true
                    )
                    
                    RecordingOptionCard(
                        title: "COURT",
                        subtitle: "WITH BALL",
                        backgroundColor: Color(red: 0.18, green: 0.50, blue: 0.39),
                        isSelected: false
                    )
                }
                
                Text("Place phone on a sturdy object with full body visible.")
                    .font(.system(size: 24, weight: .bold))
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 20)
            }
            
            Spacer()
        }
        .background(
            LinearGradient(
                gradient: Gradient(stops: [
                    .init(color: Color.black.opacity(0), location: 0.68),
                    .init(color: Color.black.opacity(0.46), location: 1.0)
                ]),
                startPoint: .top,
                endPoint: .bottom
            )
        )
    }
}

struct RecordingOptionCard: View {
    let title: String
    let subtitle: String
    let backgroundColor: Color
    let isSelected: Bool
    
    var body: some View {
        VStack(spacing: 10) {
            Text(title)
                .font(.system(size: 32, weight: .bold))
                .foregroundColor(.white)
            
            Text(subtitle)
                .font(.system(size: 16))
                .foregroundColor(.white)
        }
        .frame(width: 200, height: 120)
        .background(backgroundColor)
        .cornerRadius(20)
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(Color.white, lineWidth: isSelected ? 3 : 0)
        )
    }
}

struct RecordingInProgressView: View {
    let drill: TennisDrill
    let onComplete: () -> Void
    @State private var recordingTime = 0
    @State private var timer: Timer?
    
    var body: some View {
        VStack {
            // Header
            HStack {
                Text("Let's Play")
                    .font(.system(size: 40, weight: .semibold))
                    .foregroundColor(Color(red: 0.13, green: 0.41, blue: 0.29))
                
                Spacer()
            }
            .padding(.horizontal, 28)
            .padding(.top, 62)
            
            // Drill Info
            VStack(alignment: .leading, spacing: 2) {
                Text(drill.name)
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(.black)
                
                Text(drill.longDescription)
                    .font(.system(size: 14))
                    .foregroundColor(Color(red: 0.51, green: 0.51, blue: 0.51))
                    .fixedSize(horizontal: false, vertical: true)
                
                Text("1 FHs from the service line")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.black)
            }
            .padding(.horizontal, 30)
            .padding(.top, 6)
            
            Spacer()
            
            // Recording Area
            Rectangle()
                .fill(Color.gray.opacity(0.1))
                .frame(height: 315)
                .cornerRadius(1)
                .overlay(
                    VStack {
                        Spacer()
                        
                        Button(action: {}) {
                            Text("How to record")
                                .font(.system(size: 14, weight: .bold))
                                .foregroundColor(Color(red: 0.18, green: 0.50, blue: 0.39))
                                .padding(.horizontal, 15)
                                .padding(.vertical, 8)
                                .background(Color.white)
                                .cornerRadius(26.61)
                        }
                        .padding(.bottom, 10)
                    }
                )
                .padding(.horizontal, 30)
            
            Spacer()
            
            // Analyze Button
            Button(action: onComplete) {
                Text("Analyze Now")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(Color(red: 0.13, green: 0.41, blue: 0.29))
                    .cornerRadius(15)
            }
            .padding(.horizontal, 30)
            .padding(.bottom, 30)
        }
        .background(Color.white)
        .onAppear {
            startTimer()
        }
        .onDisappear {
            timer?.invalidate()
        }
    }
    
    private func startTimer() {
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { _ in
            recordingTime += 1
        }
    }
}

struct AnalyzingView: View {
    var body: some View {
        VStack {
            Spacer()
            
            VStack(spacing: 12) {
                Text("Success!")
                    .font(.system(size: 40, weight: .semibold))
                    .foregroundColor(Color(red: 0.13, green: 0.41, blue: 0.29))
                
                Text("In a moment, your results will show on the Saved Drills.")
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(.black)
                    .multilineTextAlignment(.center)
                
                Button(action: {}) {
                    Image(systemName: "arrow.right")
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(.white)
                        .frame(width: 32, height: 24)
                }
                .padding(.horizontal, 62)
                .padding(.vertical, 7)
                .background(Color(red: 0.13, green: 0.41, blue: 0.29))
                .cornerRadius(12)
                
                Button(action: {}) {
                    Text("Return Home")
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(.black)
                        .underline()
                }
            }
            .padding(.horizontal, 28)
            .padding(.vertical, 19)
            .background(Color.white)
            .cornerRadius(46)
            
            Spacer()
        }
        .padding(.horizontal, 16)
        .background(Color.black.opacity(0.5))
    }
}

#Preview {
    VideoRecordingView(drill: TennisDrill(
        name: "Forehand Accuracy",
        shortDescription: "1 FH",
        longDescription: "Build your forehand accuracy by focusing on technique and recovering after each hit",
        imageName: "tennis-forehand",
        type: .forehand,
        difficulty: "Beginner"
    ))
}
