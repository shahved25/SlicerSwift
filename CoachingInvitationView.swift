import SwiftUI

struct CoachingInvitationView: View {
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        VStack(spacing: 16) {
            Spacer()
            
            // Notification Card
            NotificationCard(
                title: "Join Coach John",
                body: "Allow coach john to assign you drills and monitor your progress",
                onAccept: {
                    // Handle accept action
                    presentationMode.wrappedValue.dismiss()
                },
                onDecline: {
                    // Handle decline action
                    presentationMode.wrappedValue.dismiss()
                }
            )
            
            Spacer()
        }
        .padding(.horizontal, 37.5)
        .background(Color.black.opacity(0.5))
        .onTapGesture {
            presentationMode.wrappedValue.dismiss()
        }
    }
}

struct NotificationCard: View {
    let title: String
    let body: String
    let onAccept: () -> Void
    let onDecline: () -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(alignment: .top, spacing: 12) {
                // Info icon
                Image(systemName: "info.circle")
                    .font(.system(size: 20))
                    .foregroundColor(Color(red: 0.12, green: 0.12, blue: 0.12))
                
                // Content
                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(Color(red: 0.12, green: 0.12, blue: 0.12))
                    
                    Text(body)
                        .font(.system(size: 16))
                        .foregroundColor(Color(red: 0.12, green: 0.12, blue: 0.12))
                        .fixedSize(horizontal: false, vertical: true)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }
            
            // Action buttons
            HStack(spacing: 16) {
                Button(action: onDecline) {
                    Text("Decline")
                        .font(.system(size: 16))
                        .foregroundColor(Color(red: 0.96, green: 0.96, blue: 0.96))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 8)
                        .background(Color(red: 0.17, green: 0.17, blue: 0.17))
                        .cornerRadius(8)
                }
                
                Button(action: onAccept) {
                    Text("Accept")
                        .font(.system(size: 16))
                        .foregroundColor(Color(red: 0.96, green: 0.96, blue: 0.96))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 8)
                        .background(Color(red: 0.17, green: 0.17, blue: 0.17))
                        .cornerRadius(8)
                }
            }
        }
        .padding(16)
        .background(Color.white)
        .cornerRadius(8)
        .overlay(
            RoundedRectangle(cornerRadius: 8)
                .stroke(Color(red: 0.46, green: 0.46, blue: 0.46), lineWidth: 1)
        )
        .shadow(color: .black.opacity(0.1), radius: 4, x: 0, y: 2)
    }
}

// Additional notification types
struct PopupInfoView: View {
    let title: String
    let message: String
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        VStack(spacing: 16) {
            Spacer()
            
            VStack(spacing: 16) {
                Text(title)
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(Color(red: 0.50, green: 0.50, blue: 0.50))
                    .multilineTextAlignment(.center)
                
                Text(message)
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(Color(red: 0.50, green: 0.50, blue: 0.50))
                    .multilineTextAlignment(.center)
            }
            .padding(16)
            .background(Color.white)
            .cornerRadius(19)
            .frame(width: 192, height: 88)
            
            Spacer()
        }
        .background(Color.black.opacity(0.5))
        .onTapGesture {
            presentationMode.wrappedValue.dismiss()
        }
    }
}

#Preview {
    CoachingInvitationView()
}
