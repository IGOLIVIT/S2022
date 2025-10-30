//
//  ConstellationPathGame.swift
//  S2022
//
//  Mini-game: Constellation Path - Connect stars in order
//

import SwiftUI

struct ConstellationPathGame: View {
    let onComplete: (Bool) -> Void
    
    @State private var isPlaying = false
    @State private var gameOver = false
    @State private var score = 0
    @State private var stars: [StarPoint] = []
    @State private var correctOrder: [Int] = []
    @State private var selectedStars: [Int] = []
    @State private var round = 1
    @State private var wrongStarId: Int? = nil
    
    let maxRounds = 5
    
    struct StarPoint: Identifiable {
        let id: Int
        var position: CGPoint
        var number: Int
        var isSelected: Bool = false
    }
    
    var body: some View {
        VStack {
            if !isPlaying && !gameOver {
                // Start Screen
                VStack(spacing: 30) {
                    Spacer()
                    
                    Image(systemName: "sparkles")
                        .font(.system(size: 80))
                        .foregroundColor(Theme.accentYellow)
                    
                    VStack(spacing: 12) {
                        Text("Constellation Path")
                            .font(.system(size: 32, weight: .bold))
                            .foregroundColor(.white)
                        
                        Text("Connect the stars in numerical order to complete the constellation")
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
                    success: score >= 4,
                    score: score,
                    message: score >= 4 ? "Constellation Mapped!" : "Failure is another orbit of learning.",
                    onRetry: resetGame,
                    onComplete: { onComplete(score >= 4) }
                )
            } else {
                // Game Play
                VStack(spacing: 20) {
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
                    
                    Text("Tap stars in order: 1 → \(stars.count)")
                        .font(.system(size: 16))
                        .foregroundColor(.white.opacity(0.8))
                    
                    // Game Area
                    GeometryReader { geometry in
                        ZStack(alignment: .topLeading) {
                            // Draw lines between selected stars
                            if selectedStars.count > 1 {
                                Path { path in
                                    for i in 0..<selectedStars.count - 1 {
                                        if let star1 = stars.first(where: { $0.id == selectedStars[i] }),
                                           let star2 = stars.first(where: { $0.id == selectedStars[i + 1] }) {
                                            path.move(to: star1.position)
                                            path.addLine(to: star2.position)
                                        }
                                    }
                                }
                                .stroke(Theme.accentYellow, lineWidth: 2)
                            }
                            
                            // Stars
                            ForEach(stars) { star in
                                Button(action: { selectStar(star.id) }) {
                                    ZStack {
                                        Circle()
                                            .fill(star.isSelected ? Theme.accentYellow : (wrongStarId == star.id ? Color.red.opacity(0.7) : Theme.accentOrange))
                                            .frame(width: 50, height: 50)
                                            .shadow(color: (star.isSelected ? Theme.accentYellow : Theme.accentOrange).opacity(0.5), radius: 10)
                                        
                                        Text("\(star.number)")
                                            .font(.system(size: 20, weight: .bold))
                                            .foregroundColor(.white)
                                    }
                                }
                                .frame(width: 50, height: 50)
                                .position(star.position)
                                .disabled(star.isSelected)
                            }
                        }
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                    }
                    .frame(height: 400)
                    .padding(.horizontal, 20)
                    
                    Button(action: resetRound) {
                        Text("Reset")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 15)
                            .background(Color.white.opacity(0.2))
                            .cornerRadius(12)
                    }
                    .padding(.horizontal, 40)
                    .padding(.bottom, 20)
                }
            }
        }
    }
    
    private func startGame() {
        isPlaying = true
        score = 0
        round = 1
        generateStars()
    }
    
    private func generateStars() {
        let starCount = min(3 + round, 7)
        stars = []
        selectedStars = []
        correctOrder = Array(0..<starCount)
        
        for i in 0..<starCount {
            stars.append(StarPoint(
                id: i,
                position: CGPoint(
                    x: CGFloat.random(in: 60...340),
                    y: CGFloat.random(in: 60...340)
                ),
                number: i + 1,
                isSelected: false
            ))
        }
    }
    
    private func selectStar(_ id: Int) {
        guard let index = stars.firstIndex(where: { $0.id == id }) else { return }
        
        // Check if this is the correct next star in sequence
        if id == correctOrder[selectedStars.count] {
            // Correct star selected!
            stars[index].isSelected = true
            selectedStars.append(id)
            wrongStarId = nil
            
            if selectedStars.count == stars.count {
                // Round complete - all stars connected correctly
                score += 1
                
                DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                    if round < maxRounds {
                        round += 1
                        generateStars()
                    } else {
                        endGame()
                    }
                }
            }
        } else {
            // Wrong star - show visual feedback
            wrongStarId = id
            
            // Move to next round without points after delay
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                wrongStarId = nil
                if round < maxRounds {
                    round += 1
                    generateStars()
                } else {
                    endGame()
                }
            }
        }
    }
    
    private func resetRound() {
        selectedStars = []
        wrongStarId = nil
        for i in 0..<stars.count {
            stars[i].isSelected = false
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
        round = 1
    }
}

