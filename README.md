# Slicer - Tennis Coaching SwiftUI App

A comprehensive tennis coaching app built with SwiftUI that helps players improve their technique through video analysis and personalized feedback.

## Features

### 🏠 Home Screen
- Personalized greeting and user stats
- Average technique and consistency scores
- Overall performance tracking
- Weekly progress visualization
- This week's practice recommendations

### 🎾 Weekly Challenges & All Drills
- Curated weekly challenge drills
- Complete library of tennis drills
- Forehand and backhand practice exercises
- Difficulty-based drill categorization

### 📱 Practice & Recording
- Detailed drill instructions and guidance
- Video recording functionality with setup options
- Home practice (without ball) and court practice (with ball)
- Recording guidelines and positioning help

### 📊 Analysis & Feedback
- Detailed performance analysis after each drill
- Technique accuracy scoring
- Consistency measurements
- Swing speed analysis
- Personalized feedback for improvement
- Visual breakdown of takeback, contact point, and follow-through

### 🏆 Results & Progress
- Saved drill results and history
- Performance tracking over time
- Previous session comparisons
- Achievement badges and scoring

### 🔔 Coaching Integration
- Coach invitation notifications
- Progress monitoring by certified coaches
- Personalized drill assignments

## Project Structure

```
Slicer/
├── SlicerApp.swift              # Main app entry point
├── ContentView.swift            # Root view with tab navigation
├── Models.swift                 # Data models and sample data
├── SharedComponents.swift       # Reusable UI components
│
├── Views/
│   ├── HomeView.swift          # Main dashboard
│   ├── ChallengesView.swift    # Weekly challenges and all drills
│   ├── DrillDetailView.swift   # Individual drill information
│   ├── VideoRecordingView.swift # Recording functionality
│   ├── FeedbackResultsView.swift # Analysis and feedback
│   ├── SavedDrillsView.swift   # Results and history
│   └── CoachingInvitationView.swift # Notifications
│
└── README.md                   # This file
```

## Key Components

### Data Models
- `UserStats`: User performance metrics
- `TennisDrill`: Drill information and metadata  
- `DrillResult`: Analysis results and feedback
- `TennisDataManager`: Observable data manager

### Navigation Structure
- Tab-based navigation with three main sections:
  - Home (dashboard and progress)
  - Challenges (drill library)
  - Results (saved results and history)

### Color Scheme
- Primary Teal: `#0FA3B1`
- Secondary Green: `#216849` 
- Dark Green: `#2E8062`
- Navy: `#001D46`
- Supporting grays and neutral colors

## Setup Instructions

1. **Create New Xcode Project**
   - Open Xcode
   - Create new iOS project
   - Choose SwiftUI as the interface
   - Name it "Slicer"

2. **Add SwiftUI Files**
   - Copy all `.swift` files to your Xcode project
   - Ensure all files are added to the target

3. **Configure Project**
   - Set deployment target to iOS 15.0 or later
   - Add required permissions for camera access in Info.plist:
     ```xml
     <key>NSCameraUsageDescription</key>
     <string>This app needs camera access to record tennis practice sessions for analysis.</string>
     ```

4. **Build and Run**
   - Build the project (⌘+B)
   - Run on simulator or device (⌘+R)

## Dependencies

This project uses only native SwiftUI and Foundation frameworks:
- SwiftUI for UI components
- Foundation for data models
- AVFoundation (for future camera implementation)

## Future Enhancements

- [ ] Integrate actual video recording and analysis
- [ ] Add user authentication
- [ ] Implement cloud storage for drill results
- [ ] Add social features and coach connectivity
- [ ] Machine learning integration for automated analysis
- [ ] Apple Watch companion app
- [ ] Offline mode support

## Design System

The app follows the provided Figma design specifications with:
- Consistent typography using system fonts
- Carefully crafted color palette
- Responsive layouts for different screen sizes
- Smooth animations and transitions
- Accessibility considerations

## Contributing

This is a sample implementation based on Figma designs. For production use:
- Add proper error handling
- Implement data persistence
- Add unit and UI tests
- Optimize for performance
- Add analytics and crash reporting

## License

This project is for demonstration purposes and follows the design specifications provided in the Figma mockups.
