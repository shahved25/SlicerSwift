import SwiftUI

// MARK: - Color Extensions
extension Color {
    static let slicerTeal = Color(red: 0.06, green: 0.64, blue: 0.69)
    static let slicerGreen = Color(red: 0.13, green: 0.41, blue: 0.29)
    static let slicerDarkGreen = Color(red: 0.18, green: 0.50, blue: 0.39)
    static let slicerNavy = Color(red: 0, green: 0.11, blue: 0.27)
    static let slicerGray = Color(red: 0.53, green: 0.58, blue: 0.66)
    static let slicerLightGray = Color(red: 0.88, green: 0.88, blue: 0.88)
}

// MARK: - Reusable Button Styles
struct PrimaryButtonStyle: ButtonStyle {
    let backgroundColor: Color
    
    init(backgroundColor: Color = .black) {
        self.backgroundColor = backgroundColor
    }
    
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: 16, weight: .medium))
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 14)
            .background(backgroundColor)
            .cornerRadius(8)
            .scaleEffect(configuration.isPressed ? 0.95 : 1.0)
            .animation(.easeInOut(duration: 0.1), value: configuration.isPressed)
    }
}

struct SecondaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: 16, weight: .medium))
            .foregroundColor(.black)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 14)
            .background(Color.white)
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(Color.slicerLightGray, lineWidth: 1)
            )
            .scaleEffect(configuration.isPressed ? 0.95 : 1.0)
            .animation(.easeInOut(duration: 0.1), value: configuration.isPressed)
    }
}

// MARK: - Reusable Card Views
struct CardView<Content: View>: View {
    let content: Content
    let padding: CGFloat
    let cornerRadius: CGFloat
    
    init(
        padding: CGFloat = 16,
        cornerRadius: CGFloat = 8,
        @ViewBuilder content: () -> Content
    ) {
        self.content = content()
        self.padding = padding
        self.cornerRadius = cornerRadius
    }
    
    var body: some View {
        content
            .padding(padding)
            .background(Color.white)
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius)
                    .stroke(Color.slicerLightGray, lineWidth: 1)
            )
            .cornerRadius(cornerRadius)
    }
}

// MARK: - Navigation Bar
struct CustomNavigationBar: View {
    let title: String
    let showBackButton: Bool
    let onBack: (() -> Void)?
    let showProfile: Bool
    let onProfile: (() -> Void)?
    
    init(
        title: String,
        showBackButton: Bool = false,
        onBack: (() -> Void)? = nil,
        showProfile: Bool = false,
        onProfile: (() -> Void)? = nil
    ) {
        self.title = title
        self.showBackButton = showBackButton
        self.onBack = onBack
        self.showProfile = showProfile
        self.onProfile = onProfile
    }
    
    var body: some View {
        HStack {
            if showBackButton {
                Button(action: onBack ?? {}) {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(.slicerNavy)
                        .frame(width: 38, height: 38)
                        .background(Color.white)
                        .cornerRadius(5)
                }
            } else {
                Spacer().frame(width: 38)
            }
            
            Spacer()
            
            Text(title)
                .font(.system(size: 20, weight: .semibold))
                .foregroundColor(.black)
            
            Spacer()
            
            if showProfile {
                Button(action: onProfile ?? {}) {
                    Circle()
                        .fill(Color.gray.opacity(0.3))
                        .frame(width: 24, height: 24)
                        .overlay(
                            Text("U")
                                .font(.system(size: 12, weight: .medium))
                                .foregroundColor(.black)
                        )
                }
            } else {
                Spacer().frame(width: 24)
            }
        }
        .padding(.horizontal, 16)
        .padding(.top, 40)
        .padding(.bottom, 15)
        .background(Color.white)
    }
}

// MARK: - Loading View
struct LoadingView: View {
    @State private var isAnimating = false
    
    var body: some View {
        VStack(spacing: 16) {
            Circle()
                .trim(from: 0, to: 0.7)
                .stroke(Color.slicerTeal, lineWidth: 4)
                .frame(width: 40, height: 40)
                .rotationEffect(.degrees(isAnimating ? 360 : 0))
                .animation(.linear(duration: 1).repeatForever(autoreverses: false), value: isAnimating)
            
            Text("Analyzing...")
                .font(.system(size: 16, weight: .medium))
                .foregroundColor(.slicerNavy)
        }
        .onAppear {
            isAnimating = true
        }
    }
}

// MARK: - Score Badge
struct ScoreBadge: View {
    let score: Int
    let size: CGFloat
    
    init(score: Int, size: CGFloat = 35) {
        self.score = score
        self.size = size
    }
    
    var body: some View {
        Circle()
            .fill(Color(red: 0.98, green: 0.97, blue: 0.95))
            .frame(width: size, height: size)
            .overlay(
                Text("\(score)")
                    .font(.system(size: size * 0.45, weight: .medium))
                    .foregroundColor(.slicerTeal)
            )
    }
}

// MARK: - Info Button
struct InfoButton: View {
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Image(systemName: "info.circle")
                .font(.system(size: 16))
                .foregroundColor(.gray)
        }
    }
}

// MARK: - Section Header
struct SectionHeader: View {
    let title: String
    let subtitle: String?
    
    init(title: String, subtitle: String? = nil) {
        self.title = title
        self.subtitle = subtitle
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack {
                Text(title)
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundColor(.black)
                Spacer()
            }
            
            if let subtitle = subtitle {
                HStack {
                    Text(subtitle)
                        .font(.system(size: 14))
                        .foregroundColor(.gray)
                    Spacer()
                }
            }
        }
    }
}

// MARK: - Search Bar
struct SearchBar: View {
    @Binding var text: String
    let placeholder: String
    
    init(text: Binding<String>, placeholder: String = "Search") {
        self._text = text
        self.placeholder = placeholder
    }
    
    var body: some View {
        HStack {
            TextField(placeholder, text: $text)
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(.slicerNavy)
                .padding(.horizontal, 21)
                .padding(.vertical, 16)
        }
        .background(Color.white)
        .overlay(
            RoundedRectangle(cornerRadius: 8.685)
                .stroke(Color.slicerNavy.opacity(0.22), lineWidth: 0.868)
        )
    }
}

// MARK: - Tab Bar Icon
struct TabBarIcon: View {
    let systemName: String
    let isSelected: Bool
    
    var body: some View {
        Image(systemName: systemName)
            .font(.system(size: 24))
            .foregroundColor(isSelected ? .slicerDarkGreen : Color(red: 0.66, green: 0.66, blue: 0.75))
    }
}

#Preview {
    VStack(spacing: 20) {
        CustomNavigationBar(
            title: "Slicer",
            showBackButton: true,
            showProfile: true
        )
        
        CardView {
            VStack {
                Text("Sample Card")
                    .font(.headline)
                Text("This is a reusable card component")
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }
        }
        
        Button("Primary Button") {}
            .buttonStyle(PrimaryButtonStyle())
        
        Button("Secondary Button") {}
            .buttonStyle(SecondaryButtonStyle())
        
        LoadingView()
        
        ScoreBadge(score: 85)
        
        Spacer()
    }
    .padding()
}
