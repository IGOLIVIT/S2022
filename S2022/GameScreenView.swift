//
//  GameScreenView.swift
//  S2022
//
//  Universal Game Screen Layout
//

import SwiftUI

struct GameScreenView: View {
    let game: MiniGame
    @EnvironmentObject var gameData: GameData
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        ZStack {
            AnimatedBackground()
            
            VStack {
                // Header
                HStack {
                    Button(action: { dismiss() }) {
                        Image(systemName: "xmark.circle.fill")
                            .font(.system(size: 32))
                            .foregroundColor(.white.opacity(0.8))
                    }
                    
                    Spacer()
                    
                    Text(game.name)
                        .font(.system(size: 24, weight: .bold))
                        .foregroundColor(.white)
                    
                    Spacer()
                    
                    HStack(spacing: 6) {
                        Image(systemName: "diamond.fill")
                            .font(.system(size: 16))
                            .foregroundColor(Theme.accentYellow)
                        Text("\(gameData.crystals)")
                            .font(.system(size: 18, weight: .bold))
                            .foregroundColor(.white)
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 20)
                
                // Game Content
                Group {
                    switch game.name {
                    case "Focus Orbit":
                        FocusOrbitGame(onComplete: handleCompletion)
                    case "Impulse Vector":
                        ImpulseVectorGame(onComplete: handleCompletion)
                    case "Constellation Path":
                        ConstellationPathGame(onComplete: handleCompletion)
                    case "Zen Meteor Drift":
                        ZenMeteorDriftGame(onComplete: handleCompletion)
                    default:
                        Text("Game Not Found")
                    }
                }
            }
        }
        .ignoresSafeArea()
    }
    
    private func handleCompletion(success: Bool) {
        gameData.completeMission(success: success)
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            dismiss()
        }
    }
}

