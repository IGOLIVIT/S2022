# Astral Discipline

A fully functional iOS application that combines **space exploration** with **self-discipline and personal growth** through captivating mini-games.

## 🌟 Overview

**Astral Discipline** helps users develop focus and consistency through interactive gameplay. Each mini-game symbolizes a "discipline module": attention, timing, patience, and precision. The app features a premium artistic design with fluid animations and a cohesive space theme.

## 🎮 Features

### Onboarding Experience
- **3 Animated Slides**:
  - "Explore the Cosmos Within" with parallax stars
  - "Each Challenge Builds Discipline" with animated spaceship and asteroids
  - "Start Your Astral Journey" with glowing call-to-action

### Home Screen (Mission Control)
- Animated deep space background with star motion
- Energy core indicator showing crystal fragments earned
- 4 Mini-games with beautiful icons and descriptions
- Direct access to stats and progress tracking

### Mini-Games

#### 1. Focus Orbit
Tap rhythmically to keep your ship centered in orbit. Tests sustained attention and timing.
- **Goal**: Maintain ship position near the center
- **Success**: Score 20+ points in 30 seconds

#### 2. Impulse Vector
Tap exactly when the moving star aligns with the target. Tests reaction time and precision.
- **Goal**: Tap when stars align perfectly
- **Success**: Score 7+ out of 10 rounds

#### 3. Constellation Path
Connect stars in numerical order to complete constellations. Tests memory and spatial awareness.
- **Goal**: Connect stars in correct sequence
- **Success**: Complete 4+ out of 5 constellations

#### 4. Zen Meteor Drift
Swipe to avoid incoming meteors. Tests focus and reflexes under pressure.
- **Goal**: Survive for 45 seconds avoiding meteors
- **Success**: Score 30+ points (survive with lives remaining)

### Stats & Progress Screen
- Total missions completed
- Current success streak
- Crystal fragments collected
- 7-day activity chart with animations
- Motivational quotes
- Progress reset option with confirmation

## 🎨 Design

### Color Scheme
- **Primary Background**: Deep navy blue `#10172A`
- **Accent (Buttons)**: Vibrant orange `#F8B133`
- **Highlights**: Warm yellow `#FAD84C`

### Visual Features
- Smooth animations and transitions
- Parallax effects and moving stars
- Glowing elements and particle effects
- Premium rounded corners and spacing
- Responsive layout supporting iPhone and iPad

## 🛠 Technical Details

### Architecture
- **SwiftUI**: Modern declarative UI framework
- **MVVM Pattern**: Clean separation of concerns
- **Combine Framework**: Reactive timer updates
- **UserDefaults**: Persistent progress tracking

### Key Components
- `ContentView`: Main navigation controller
- `GameData`: ObservableObject managing app state
- `Theme`: Centralized color and style definitions
- `AnimatedBackground`: Reusable space background with stars
- Individual game views with shared result screen

### Requirements
- iOS 15.6 or later
- Xcode 16.0 or later
- Swift 5.0

## 🚀 Getting Started

1. Open `S2022.xcodeproj` in Xcode
2. Select your target device (iPhone or iPad simulator)
3. Build and run (⌘R)

## 📱 App Flow

```
Launch → Onboarding (first time) → Mission Control
         ↓
         Choose Mini-Game → Play → Result → Return to Mission Control
         ↓
         View Stats → See Progress → Continue Playing
```

## 🎯 Success Criteria

Each mini-game has specific success thresholds:
- Rewards 5 crystal fragments per successful completion
- Builds success streak with consecutive wins
- Streak resets on failed missions
- Motivational feedback: "Failure is another orbit of learning"

## 🌈 No Login Required

The app works completely offline with no login, photo, or location access. All progress is stored locally on the device.

## ✨ Highlights

- **Fully Functional**: Every button and navigation works perfectly
- **No Placeholders**: All features are implemented and connected
- **Beautiful Animations**: Smooth transitions throughout
- **Consistent Design**: Professional spacing and layout
- **Meaningful Theme**: Space exploration as a metaphor for personal growth

## 📝 File Structure

```
S2022/
├── S2022App.swift              # App entry point
├── ContentView.swift            # Main navigation
├── Theme.swift                  # Color scheme and styles
├── GameData.swift              # Game state management
├── AnimatedBackground.swift    # Space background component
├── OnboardingView.swift        # 3-slide onboarding
├── HomeView.swift              # Mission Control screen
├── GameScreenView.swift        # Game wrapper
├── GameResultView.swift        # Shared result screen
├── FocusOrbitGame.swift        # Mini-game 1
├── ImpulseVectorGame.swift    # Mini-game 2
├── ConstellationPathGame.swift # Mini-game 3
├── ZenMeteorDriftGame.swift   # Mini-game 4
└── StatsView.swift             # Progress tracking
```

## 🎓 Educational Value

Astral Discipline teaches:
- **Focus**: Sustained attention through repetitive tasks
- **Timing**: Precision and reaction speed
- **Memory**: Pattern recognition and sequence recall
- **Patience**: Calm under pressure and persistence

---

**Built with ❤️ for those on their journey to self-mastery**

