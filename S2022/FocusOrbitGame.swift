//
//  FocusOrbitGame.swift
//  S2022
//
//  Mini-game: Focus Orbit - Tap rhythmically to keep centered
//

import SwiftUI
import Combine

struct FocusOrbitGame: View {
    let onComplete: (Bool) -> Void
    
    @State private var orbitAngle: Double = 0
    @State private var shipPosition: CGFloat = 0.5 // 0 to 1, where 0.5 is center
    @State private var isPlaying = false
    @State private var score = 0
    @State private var timeRemaining = 30
    @State private var gameOver = false
    @State private var tapCount = 0
    
    var body: some View {
        VStack {
            if !isPlaying && !gameOver {
                // Start Screen
                VStack(spacing: 30) {
                    Spacer()
                    
                    Image(systemName: "circle.circle")
                        .font(.system(size: 80))
                        .foregroundColor(Theme.accentOrange)
                    
                    VStack(spacing: 12) {
                        Text("Focus Orbit")
                            .font(.system(size: 32, weight: .bold))
                            .foregroundColor(.white)
                        
                        Text("Tap rhythmically to keep your ship centered in orbit")
                            .font(.system(size: 16))
                            .foregroundColor(.white.opacity(0.8))
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 40)
                    }
                    
                    Spacer()
                    
                    Button(action: startGame) {
                        Text("Start Mission")
                            .font(.system(size: 20, weight: .bold))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 18)
                            .background(Theme.buttonGradient)
                            .cornerRadius(16)
                    }
                    .padding(.horizontal, 40)
                    .padding(.bottom, 40)
                }
            } else if gameOver {
                // Game Over Screen
                GameResultView(
                    success: score >= 20,
                    score: score,
                    message: score >= 20 ? "Orbit Mastered!" : "Failure is another orbit of learning.",
                    onRetry: resetGame,
                    onComplete: { onComplete(score >= 20) }
                )
            } else {
                // Game Play
                VStack(spacing: 20) {
                    // Stats
                    HStack {
                        VStack(alignment: .leading) {
                            Text("Time: \(timeRemaining)s")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundColor(.white)
                        }
                        
                        Spacer()
                        
                        VStack(alignment: .trailing) {
                            Text("Score: \(score)")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundColor(Theme.accentYellow)
                        }
                    }
                    .padding(.horizontal, 20)
                    
                    Spacer()
                    
                    // Game Area
                    ZStack {
                        // Orbit rings
                        ForEach(0..<3) { i in
                            Circle()
                                .stroke(Theme.accentYellow.opacity(0.2 + Double(i) * 0.1), lineWidth: 2)
                                .frame(width: CGFloat(120 + i * 60), height: CGFloat(120 + i * 60))
                        }
                        
                        // Center target
                        Circle()
                            .fill(Theme.accentYellow.opacity(0.3))
                            .frame(width: 80, height: 80)
                        
                        Circle()
                            .fill(Theme.accentYellow)
                            .frame(width: 40, height: 40)
                        
                        // Ship
                        Image(systemName: "airplane")
                            .font(.system(size: 32))
                            .foregroundColor(Theme.accentOrange)
                            .rotationEffect(.degrees(orbitAngle))
                            .offset(y: -shipPosition * 120)
                            .rotationEffect(.degrees(orbitAngle))
                    }
                    .frame(height: 300)
                    
                    // Position indicator
                    VStack(spacing: 10) {
                        Text(shipPosition >= 0.4 && shipPosition <= 0.6 ? "Perfect!" : "Tap to center!")
                            .font(.system(size: 16, weight: .bold))
                            .foregroundColor(shipPosition >= 0.4 && shipPosition <= 0.6 ? Theme.accentYellow : .white.opacity(0.6))
                        
                        HStack(spacing: 4) {
                            ForEach(0..<10) { i in
                                Rectangle()
                                    .fill(abs(shipPosition - 0.5) * 10 <= CGFloat(i) ? Theme.accentYellow : Color.gray.opacity(0.3))
                                    .frame(width: 30, height: 8)
                                    .cornerRadius(4)
                            }
                        }
                    }
                    
                    Spacer()
                    
                    // Tap Button
                    Button(action: tap) {
                        Text("TAP")
                            .font(.system(size: 28, weight: .bold))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 25)
                            .background(Theme.buttonGradient)
                            .cornerRadius(20)
                            .shadow(color: Theme.accentOrange.opacity(0.5), radius: 10)
                    }
                    .padding(.horizontal, 40)
                    .padding(.bottom, 40)
                }
            }
        }
        .onReceive(Timer.publish(every: 0.05, on: .main, in: .common).autoconnect()) { _ in
            if isPlaying {
                updateGame()
            }
        }
    }
    
    private func startGame() {
        isPlaying = true
        score = 0
        timeRemaining = 30
        shipPosition = 0.5
        orbitAngle = 0
        tapCount = 0
        
        Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { timer in
            if timeRemaining > 0 {
                timeRemaining -= 1
            } else {
                timer.invalidate()
                endGame()
            }
        }
    }
    
    private func updateGame() {
        orbitAngle += 2
        shipPosition += 0.005 // Drift outward (slower)
        
        if shipPosition > 1 {
            shipPosition = 1
        }
        
        // Score when centered - only if in good range
        if shipPosition >= 0.4 && shipPosition <= 0.6 {
            score += 1
        }
    }
    
    private func tap() {
        tapCount += 1
        shipPosition -= 0.08 // Pull toward center (gentler)
        if shipPosition < 0 {
            shipPosition = 0
        }
    }
    
    private func endGame() {
        isPlaying = false
        gameOver = true
    }
    
    private func resetGame() {
        gameOver = false
        isPlaying = false
        score = 0
        timeRemaining = 30
    }
}

