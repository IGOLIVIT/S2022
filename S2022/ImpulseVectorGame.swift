//
//  ImpulseVectorGame.swift
//  S2022
//
//  Mini-game: Impulse Vector - Tap when stars align
//

import SwiftUI
import Combine

struct ImpulseVectorGame: View {
    let onComplete: (Bool) -> Void
    
    @State private var isPlaying = false
    @State private var gameOver = false
    @State private var score = 0
    @State private var round = 0
    @State private var targetPosition: CGFloat = 0
    @State private var movingPosition: CGFloat = 0
    @State private var isMoving = false
    @State private var speed: Double = 0.02
    @State private var feedback = ""
    @State private var feedbackColor = Color.white
    
    let maxRounds = 10
    
    var body: some View {
        VStack {
            if !isPlaying && !gameOver {
                // Start Screen
                VStack(spacing: 30) {
                    Spacer()
                    
                    Image(systemName: "star.circle.fill")
                        .font(.system(size: 80))
                        .foregroundColor(Theme.accentYellow)
                    
                    VStack(spacing: 12) {
                        Text("Impulse Vector")
                            .font(.system(size: 32, weight: .bold))
                            .foregroundColor(.white)
                        
                        Text("Tap exactly when the moving star aligns with the target")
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
                    success: score >= 7,
                    score: score,
                    message: score >= 7 ? "Perfect Timing!" : "Failure is another orbit of learning.",
                    onRetry: resetGame,
                    onComplete: { onComplete(score >= 7) }
                )
            } else {
                // Game Play
                VStack(spacing: 30) {
                    // Stats
                    HStack {
                        Text("Round: \(round)/\(maxRounds)")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(.white)
                        
                        Spacer()
                        
                        Text("Score: \(score)")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(Theme.accentYellow)
                    }
                    .padding(.horizontal, 20)
                    
                    Spacer()
                    
                    // Feedback
                    Text(feedback)
                        .font(.system(size: 24, weight: .bold))
                        .foregroundColor(feedbackColor)
                        .frame(height: 30)
                    
                    // Game Area
                    GeometryReader { geometry in
                        ZStack {
                            // Track line
                            Rectangle()
                                .fill(Color.white.opacity(0.2))
                                .frame(height: 4)
                            
                            // Target star
                            Image(systemName: "star.fill")
                                .font(.system(size: 40))
                                .foregroundColor(Theme.accentYellow)
                                .position(x: targetPosition * geometry.size.width, y: geometry.size.height / 2)
                            
                            // Moving star
                            Image(systemName: "star.circle")
                                .font(.system(size: 40))
                                .foregroundColor(Theme.accentOrange)
                                .position(x: movingPosition * geometry.size.width, y: geometry.size.height / 2)
                        }
                        .frame(maxWidth: .infinity, maxHeight: 150)
                    }
                    .frame(height: 150)
                    .padding(.horizontal, 20)
                    
                    Spacer()
                    
                    // Tap Button
                    Button(action: tap) {
                        Text("TAP NOW")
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
                    .disabled(!isMoving)
                    .opacity(isMoving ? 1 : 0.5)
                }
            }
        }
        .onReceive(Timer.publish(every: 0.016, on: .main, in: .common).autoconnect()) { _ in
            if isMoving {
                updateMovement()
            }
        }
    }
    
    private func startGame() {
        isPlaying = true
        score = 0
        round = 0
        startNextRound()
    }
    
    private func startNextRound() {
        if round < maxRounds {
            round += 1
            targetPosition = CGFloat.random(in: 0.2...0.8)
            movingPosition = 0
            isMoving = true
            speed = Double.random(in: 0.015...0.025)
            feedback = ""
        } else {
            endGame()
        }
    }
    
    private func updateMovement() {
        movingPosition += CGFloat(speed)
        
        if movingPosition >= 1 {
            // Missed
            feedback = "Missed!"
            feedbackColor = .red.opacity(0.8)
            isMoving = false
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                startNextRound()
            }
        }
    }
    
    private func tap() {
        isMoving = false
        
        let distance = abs(movingPosition - targetPosition)
        
        if distance < 0.05 {
            feedback = "Perfect!"
            feedbackColor = Theme.accentYellow
            score += 1
        } else if distance < 0.1 {
            feedback = "Good"
            feedbackColor = Theme.accentOrange
            score += 1
        } else {
            feedback = "Too far"
            feedbackColor = .red.opacity(0.8)
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            startNextRound()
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
        round = 0
    }
}

