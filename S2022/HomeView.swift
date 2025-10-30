//
//  HomeView.swift
//  S2022
//
//  Mission Control - Home Screen
//

import SwiftUI

struct HomeView: View {
    @EnvironmentObject var gameData: GameData
    @State private var selectedGame: MiniGame?
    @State private var showStats = false
    @State private var energyPulse: CGFloat = 1
    
    var body: some View {
        NavigationView {
            ZStack {
                AnimatedBackground()
                
                ScrollView {
                    VStack(spacing: 30) {
                        // Header
                        VStack(spacing: 12) {
                            Text("Choose Your")
                                .font(.system(size: 28, weight: .semibold))
                                .foregroundColor(.white.opacity(0.9))
                            
                            Text("Discipline Mission")
                                .font(.system(size: 34, weight: .bold))
                                .foregroundColor(Theme.accentOrange)
                        }
                        .padding(.top, 60)
                        
                        // Energy Core Indicator
                        HStack {
                            Spacer()
                            
                            VStack(spacing: 8) {
                                ZStack {
                                    Circle()
                                        .fill(Theme.accentYellow.opacity(0.2))
                                        .frame(width: 60, height: 60)
                                        .scaleEffect(energyPulse)
                                    
                                    Image(systemName: "diamond.fill")
                                        .font(.system(size: 28))
                                        .foregroundColor(Theme.accentYellow)
                                }
                                
                                Text("\(gameData.crystals)")
                                    .font(.system(size: 16, weight: .bold))
                                    .foregroundColor(.white)
                            }
                            .padding(.trailing, 30)
                        }
                        
                        // Mini-game Grid
                        VStack(spacing: 20) {
                            ForEach(miniGames) { game in
                                MiniGameButton(game: game) {
                                    selectedGame = game
                                }
                            }
                        }
                        .padding(.horizontal, 20)
                        .padding(.top, 10)
                        
                        // Stats Button
                        Button(action: { showStats = true }) {
                            HStack {
                                Image(systemName: "chart.bar.fill")
                                    .font(.system(size: 20))
                                Text("View Progress")
                                    .font(.system(size: 18, weight: .semibold))
                            }
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 18)
                            .background(Color.white.opacity(0.15))
                            .cornerRadius(16)
                            .overlay(
                                RoundedRectangle(cornerRadius: 16)
                                    .stroke(Theme.accentYellow.opacity(0.3), lineWidth: 1)
                            )
                        }
                        .padding(.horizontal, 20)
                        .padding(.top, 10)
                        .padding(.bottom, 40)
                    }
                }
            }
            .ignoresSafeArea()
            .navigationBarHidden(true)
            .sheet(item: $selectedGame) { game in
                GameScreenView(game: game)
                    .environmentObject(gameData)
            }
            .sheet(isPresented: $showStats) {
                StatsView()
                    .environmentObject(gameData)
            }
        }
        .navigationViewStyle(StackNavigationViewStyle())
        .onAppear {
            withAnimation(.easeInOut(duration: 1.5).repeatForever(autoreverses: true)) {
                energyPulse = 1.2
            }
        }
    }
}

struct MiniGameButton: View {
    let game: MiniGame
    let action: () -> Void
    
    @State private var isPressed = false
    
    var body: some View {
        Button(action: {
            isPressed = true
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                isPressed = false
                action()
            }
        }) {
            HStack(spacing: 20) {
                ZStack {
                    Circle()
                        .fill(Theme.buttonGradient)
                        .frame(width: 70, height: 70)
                        .shadow(color: Theme.accentOrange.opacity(0.4), radius: 10)
                    
                    Image(systemName: game.icon)
                        .font(.system(size: 32))
                        .foregroundColor(.white)
                }
                
                VStack(alignment: .leading, spacing: 6) {
                    Text(game.name)
                        .font(.system(size: 22, weight: .bold))
                        .foregroundColor(.white)
                    
                    Text(game.description)
                        .font(.system(size: 14, weight: .regular))
                        .foregroundColor(.white.opacity(0.7))
                        .lineLimit(2)
                }
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundColor(Theme.accentYellow)
            }
            .padding(20)
            .background(
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color.white.opacity(0.1))
                    .overlay(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(Theme.accentOrange.opacity(0.3), lineWidth: 1)
                    )
            )
            .scaleEffect(isPressed ? 0.95 : 1.0)
        }
        .buttonStyle(PlainButtonStyle())
    }
}

