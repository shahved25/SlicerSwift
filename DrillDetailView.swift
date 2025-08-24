import SwiftUI

struct DrillDetailView: View {
    let drill: TennisDrill
    @Environment(\.presentationMode) var presentationMode
    @State private var showVideoRecording = false
    
    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                // Header
                DrillDetailHeaderView {
                    presentationMode.wrappedValue.dismiss()
                }
                
                // Drill Image and Info
                DrillImageInfoView(drill: drill)
                
                // Action Button and Last Score
                DrillActionView(drill: drill) {
                    showVideoRecording = true
                }
                
                // Previous Scores Table
                PreviousScoresView()
                
                Spacer(minLength: 50)
            }
        }
        .navigationBarHidden(true)
        .background(Color.white)
        .sheet(isPresented: $showVideoRecording) {
            VideoRecordingView(drill: drill)
        }
    }
}

struct DrillDetailHeaderView: View {
    let onBack: () -> Void
    
    var body: some View {
        HStack {
            Button(action: onBack) {
                HStack {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(Color(red: 0, green: 0.11, blue: 0.27))
                    
                    Text("Back")
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(Color(red: 0, green: 0.11, blue: 0.27))
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(Color.white)
                .cornerRadius(5)
            }
            
            Spacer()
            
            Text("Today's Practice")
                .font(.system(size: 17, weight: .semibold))
                .foregroundColor(.black)
            
            Spacer()
            
            // Invisible spacer to center the title
            HStack {
                Text("Back")
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(.clear)
            }
            .padding(.horizontal, 16)
        }
        .padding(.horizontal, 11)
        .padding(.top, 42)
        .padding(.bottom, 19)
        .background(Color.white)
        .overlay(
            Rectangle()
                .frame(height: 0.5)
                .foregroundColor(Color(red: 0.90, green: 0.90, blue: 0.90))
                .offset(y: 19.25),
            alignment: .bottom
        )
    }
}

struct DrillImageInfoView: View {
    let drill: TennisDrill
    
    var body: some View {
        VStack(spacing: 6) {
            // Large drill image
            Rectangle()
                .fill(Color.gray.opacity(0.2))
                .frame(width: 333, height: 333)
                .cornerRadius(8.685)
                .overlay(
                    VStack {
                        Image(systemName: "figure.tennis")
                            .font(.system(size: 60))
                            .foregroundColor(.gray)
                        Text("Tennis Drill")
                            .font(.system(size: 16))
                            .foregroundColor(.gray)
                    }
                )
            
            // Drill Information
            HStack {
                VStack(alignment: .leading, spacing: 6) {
                    Text(drill.name)
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundColor(.black)
                    
                    Text(drill.shortDescription)
                        .font(.system(size: 14))
                        .foregroundColor(.black)
                    
                    Text(drill.longDescription)
                        .font(.system(size: 14))
                        .foregroundColor(Color(red: 0.51, green: 0.51, blue: 0.51))
                        .fixedSize(horizontal: false, vertical: true)
                }
                
                Spacer()
                
                VStack {
                    Button(action: {}) {
                        Image(systemName: "play.circle")
                            .font(.system(size: 48))
                            .foregroundColor(.black)
                    }
                    
                    Text("Play")
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundColor(.black)
                }
            }
            .padding(.horizontal, 20)
        }
        .padding(.vertical, 9)
    }
}

struct DrillActionView: View {
    let drill: TennisDrill
    let onStartDrill: () -> Void
    
    var body: some View {
        VStack(spacing: 5) {
            // Let's Do It Button
            Button(action: onStartDrill) {
                Text("Let's Do It")
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(Color.black)
                    .cornerRadius(8)
            }
            .padding(.horizontal, 16)
            
            // Beat your last score text
            HStack {
                Text("Let's beat your last score")
                    .font(.system(size: 14))
                    .foregroundColor(Color(red: 0.24, green: 0.22, blue: 0.22))
                Spacer()
            }
            .padding(.horizontal, 16)
        }
        .padding(.top, 5)
        .padding(.bottom, 39)
    }
}

struct PreviousScoresView: View {
    var body: some View {
        VStack(spacing: 0) {
            // Table Headers
            HStack {
                Text("Date")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(Color(red: 0.29, green: 0.27, blue: 0.31))
                    .frame(maxWidth: .infinity, alignment: .leading)
                
                Text("TA")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(Color(red: 0.29, green: 0.27, blue: 0.31))
                    .frame(width: 67, alignment: .center)
                
                Text("Consistency")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(Color(red: 0.29, green: 0.27, blue: 0.31))
                    .frame(width: 85, alignment: .center)
                
                Text("SS")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(Color(red: 0.29, green: 0.27, blue: 0.31))
                    .frame(width: 69, alignment: .center)
                
                Text("Restarts")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(Color(red: 0.29, green: 0.27, blue: 0.31))
                    .frame(maxWidth: .infinity, alignment: .center)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 14)
            .background(Color.white)
            
            // Sample Score Row
            HStack {
                Text("10/7")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(Color(red: 0.37, green: 0.35, blue: 0.44))
                    .frame(maxWidth: .infinity, alignment: .leading)
                
                Text("70")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(Color(red: 0.37, green: 0.35, blue: 0.44))
                    .frame(width: 67, alignment: .center)
                
                Text("82")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(Color(red: 0.37, green: 0.35, blue: 0.44))
                    .frame(width: 85, alignment: .center)
                
                Text("1.40")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(Color(red: 0.37, green: 0.35, blue: 0.44))
                    .frame(width: 69, alignment: .center)
                
                Text("0")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(Color(red: 0.37, green: 0.35, blue: 0.44))
                    .frame(maxWidth: .infinity, alignment: .center)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 16)
            .background(Color.white)
        }
    }
}

#Preview {
    DrillDetailView(drill: TennisDrill(
        name: "Forehand Accuracy",
        shortDescription: "1 FH",
        longDescription: "Build your forehand accuracy by focusing on technique and recovering after each hit",
        imageName: "tennis-forehand",
        type: .forehand,
        difficulty: "Beginner"
    ))
}
