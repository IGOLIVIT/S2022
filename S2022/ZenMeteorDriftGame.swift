//
//  ZenMeteorDriftGame.swift
//  S2022
//
//  Mini-game: Zen Meteor Drift - Avoid meteors with swipes
//

import SwiftUI
import Combine

struct ZenMeteorDriftGame: View {
    let onComplete: (Bool) -> Void
    
    @State private var isPlaying = false
    @State private var gameOver = false
    @State private var score = 0
    @State private var shipPosition: CGFloat = 0.5 // 0 (left) to 1 (right)
    @State private var meteors: [Meteor] = []
    @State private var timeRemaining = 45
    @State private var lives = 3
    
    struct Meteor: Identifiable {
        let id = UUID()
        var x: CGFloat
        var y: CGFloat
        let speed: CGFloat
        let size: CGFloat
    }
    
    var body: some View {
        VStack {
            if !isPlaying && !gameOver {
                // Start Screen
                VStack(spacing: 30) {
                    Spacer()
                    
                    Image(systemName: "moonphase.full.moon")
                        .font(.system(size: 80))
                        .foregroundColor(Theme.accentYellow)
                    
                    VStack(spacing: 12) {
                        Text("Zen Meteor Drift")
                            .font(.system(size: 32, weight: .bold))
                            .foregroundColor(.white)
                        
                        Text("Swipe left and right to avoid meteors. Stay calm and survive!")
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
                    success: score >= 30,
                    score: score,
                    message: score >= 30 ? "Zen Master!" : "Failure is another orbit of learning.",
                    onRetry: resetGame,
                    onComplete: { onComplete(score >= 30) }
                )
            } else {
                // Game Play
                VStack(spacing: 0) {
                    // Stats
                    HStack {
                        HStack(spacing: 8) {
                            ForEach(0..<lives, id: \.self) { _ in
                                Image(systemName: "heart.fill")
                                    .foregroundColor(.red)
                            }
                        }
                        
                        Spacer()
                        
                        Text("Time: \(timeRemaining)s")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(.white)
                        
                        Spacer()
                        
                        Text("Score: \(score)")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(Theme.accentYellow)
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 10)
                    
                    // Game Area
                    GeometryReader { geometry in
                        ZStack {
                            // Meteors
                            ForEach(meteors) { meteor in
                                Circle()
                                    .fill(Color.gray)
                                    .frame(width: meteor.size, height: meteor.size)
                                    .overlay(
                                        Circle()
                                            .stroke(Color.white.opacity(0.3), lineWidth: 2)
                                    )
                                    .position(
                                        x: meteor.x * geometry.size.width,
                                        y: meteor.y * geometry.size.height
                                    )
                            }
                            
                            // Ship
                            VStack(spacing: 4) {
                                Image(systemName: "airplane")
                                    .font(.system(size: 40))
                                    .foregroundColor(Theme.accentOrange)
                                    .rotationEffect(.degrees(90))
                                    .shadow(color: Theme.accentOrange.opacity(0.6), radius: 10)
                                
                                // Thrust effect
                                Rectangle()
                                    .fill(Theme.accentYellow.opacity(0.6))
                                    .frame(width: 4, height: 20)
                                    .blur(radius: 2)
                            }
                            .position(
                                x: shipPosition * geometry.size.width,
                                y: geometry.size.height - 80
                            )
                        }
                    }
                    .gesture(
                        DragGesture()
                            .onChanged { value in
                                let screenWidth = UIScreen.main.bounds.width
                                shipPosition = max(0.1, min(0.9, value.location.x / screenWidth))
                            }
                    )
                }
            }
        }
        .onReceive(Timer.publish(every: 0.03, on: .main, in: .common).autoconnect()) { _ in
            if isPlaying {
                updateGame()
            }
        }
    }
    
    private func startGame() {
        isPlaying = true
        score = 0
        timeRemaining = 45
        lives = 3
        meteors = []
        shipPosition = 0.5
        
        Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { timer in
            if timeRemaining > 0 && lives > 0 {
                timeRemaining -= 1
                score += 1
            } else {
                timer.invalidate()
                endGame()
            }
        }
    }
    
    private func updateGame() {
        // Move meteors down
        for i in 0..<meteors.count {
            meteors[i].y += meteors[i].speed
        }
        
        // Remove off-screen meteors
        meteors.removeAll { $0.y > 1.2 }
        
        // Spawn new meteors
        if Double.random(in: 0...1) < 0.05 {
            meteors.append(Meteor(
                x: CGFloat.random(in: 0.1...0.9),
                y: -0.1,
                speed: CGFloat.random(in: 0.008...0.015),
                size: CGFloat.random(in: 30...50)
            ))
        }
        
        // Check collisions
        let shipRadius: CGFloat = 25
        for meteor in meteors {
            let shipScreenY: CGFloat = 0.85
            
            if abs(meteor.y - shipScreenY) < 0.08 {
                let distance = abs(meteor.x - shipPosition)
                if distance < (meteor.size / UIScreen.main.bounds.width + shipRadius / UIScreen.main.bounds.width) {
                    // Collision!
                    lives -= 1
                    meteors.removeAll { $0.id == meteor.id }
                    
                    if lives <= 0 {
                        endGame()
                    }
                }
            }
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
        lives = 3
    }
}

