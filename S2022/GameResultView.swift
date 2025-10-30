//
//  GameResultView.swift
//  S2022
//
//  Shared Game Result Screen
//

import SwiftUI

struct GameResultView: View {
    let success: Bool
    let score: Int
    let message: String
    let onRetry: () -> Void
    let onComplete: () -> Void
    
    @State private var scale: CGFloat = 0.5
    @State private var opacity: Double = 0
    @State private var hasReportedResult = false
    
    var body: some View {
        VStack(spacing: 40) {
            Spacer()
            
            // Result Icon
            ZStack {
                Circle()
                    .fill(success ? Theme.accentYellow.opacity(0.2) : Color.red.opacity(0.2))
                    .frame(width: 150, height: 150)
                    .scaleEffect(scale)
                
                Image(systemName: success ? "star.fill" : "arrow.clockwise")
                    .font(.system(size: 70))
                    .foregroundColor(success ? Theme.accentYellow : .red.opacity(0.8))
            }
            .opacity(opacity)
            
            VStack(spacing: 12) {
                Text(success ? "Mission Complete!" : "Mission Failed")
                    .font(.system(size: 32, weight: .bold))
                    .foregroundColor(.white)
                
                Text(message)
                    .font(.system(size: 18))
                    .foregroundColor(.white.opacity(0.8))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 40)
            }
            .opacity(opacity)
            
            // Score
            VStack(spacing: 8) {
                Text("Final Score")
                    .font(.system(size: 16))
                    .foregroundColor(.white.opacity(0.7))
                
                Text("\(score)")
                    .font(.system(size: 48, weight: .bold))
                    .foregroundColor(Theme.accentOrange)
                
                // Reward indicator
                if success {
                    HStack(spacing: 6) {
                        Image(systemName: "diamond.fill")
                            .font(.system(size: 20))
                            .foregroundColor(Theme.accentYellow)
                        Text("+5 Crystals")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(Theme.accentYellow)
                    }
                    .padding(.top, 8)
                }
            }
            .opacity(opacity)
            
            Spacer()
            
            // Buttons
            VStack(spacing: 16) {
                if success {
                    Button(action: {
                        // Just dismiss - result already reported in onAppear
                    }) {
                        HStack {
                            Text("Continue")
                                .font(.system(size: 20, weight: .bold))
                            Image(systemName: "arrow.right")
                        }
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 18)
                        .background(Theme.buttonGradient)
                        .cornerRadius(16)
                        .shadow(color: Theme.accentOrange.opacity(0.5), radius: 10)
                    }
                }
                
                Button(action: onRetry) {
                    Text("Try Again")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(Color.white.opacity(0.15))
                        .cornerRadius(16)
                }
            }
            .padding(.horizontal, 40)
            .padding(.bottom, 40)
            .opacity(opacity)
        }
        .onAppear {
            // Report result once when view appears
            if !hasReportedResult {
                onComplete()
                hasReportedResult = true
            }
            
            withAnimation(.spring(response: 0.6, dampingFraction: 0.6)) {
                scale = 1.2
            }
            
            withAnimation(.easeIn(duration: 0.5)) {
                opacity = 1
            }
        }
    }
}

