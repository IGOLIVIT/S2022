//
//  StatsView.swift
//  S2022
//
//  Stats & Settings Screen
//

import SwiftUI

struct StatsView: View {
    @EnvironmentObject var gameData: GameData
    @Environment(\.dismiss) var dismiss
    @State private var showResetAlert = false
    @State private var animateChart = false
    
    var body: some View {
        ZStack {
            // Background gradient
            LinearGradient(
                colors: [Theme.primaryBackground, Color(hex: "#1A2540"), Theme.accentOrange.opacity(0.2)],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 30) {
                    // Header
                    HStack {
                        Button(action: { dismiss() }) {
                            Image(systemName: "xmark.circle.fill")
                                .font(.system(size: 32))
                                .foregroundColor(.white.opacity(0.8))
                        }
                        
                        Spacer()
                        
                        Text("Your Progress")
                            .font(.system(size: 28, weight: .bold))
                            .foregroundColor(.white)
                        
                        Spacer()
                        
                        // Invisible spacer for balance
                        Image(systemName: "xmark.circle.fill")
                            .font(.system(size: 32))
                            .foregroundColor(.clear)
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 20)
                    
                    // Main Stats Cards
                    VStack(spacing: 20) {
                        HStack(spacing: 15) {
                            StatCard(
                                icon: "star.fill",
                                value: "\(gameData.totalMissions)",
                                label: "Missions",
                                color: Theme.accentYellow
                            )
                            
                            StatCard(
                                icon: "flame.fill",
                                value: "\(gameData.successStreak)",
                                label: "Streak",
                                color: Theme.accentOrange
                            )
                        }
                        
                        StatCard(
                            icon: "diamond.fill",
                            value: "\(gameData.crystals)",
                            label: "Crystal Fragments",
                            color: Theme.accentYellow,
                            isWide: true
                        )
                    }
                    .padding(.horizontal, 20)
                    
                    // Daily Progress Chart
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Last 7 Days")
                            .font(.system(size: 20, weight: .bold))
                            .foregroundColor(.white)
                            .padding(.horizontal, 20)
                        
                        HStack(alignment: .bottom, spacing: 12) {
                            ForEach(0..<7, id: \.self) { index in
                                VStack(spacing: 8) {
                                    // Bar
                                    RoundedRectangle(cornerRadius: 8)
                                        .fill(Theme.buttonGradient)
                                        .frame(
                                            width: 40,
                                            height: animateChart ? CGFloat(max(20, gameData.dailyProgress[index] * 15)) : 20
                                        )
                                        .shadow(color: Theme.accentOrange.opacity(0.4), radius: 5)
                                    
                                    // Day label
                                    Text(getDayLabel(for: index))
                                        .font(.system(size: 12, weight: .medium))
                                        .foregroundColor(.white.opacity(0.6))
                                }
                            }
                        }
                        .frame(maxWidth: .infinity)
                        .frame(height: 150)
                        .padding(.horizontal, 20)
                    }
                    .padding(.vertical, 20)
                    .background(
                        RoundedRectangle(cornerRadius: 20)
                            .fill(Color.white.opacity(0.05))
                    )
                    .padding(.horizontal, 20)
                    
                    // Motivational Quote
                    VStack(spacing: 12) {
                        Image(systemName: "quote.opening")
                            .font(.system(size: 24))
                            .foregroundColor(Theme.accentYellow.opacity(0.6))
                        
                        Text("Every challenge is a step toward mastery")
                            .font(.system(size: 18, weight: .medium, design: .serif))
                            .foregroundColor(.white.opacity(0.9))
                            .multilineTextAlignment(.center)
                    }
                    .padding(.vertical, 25)
                    .padding(.horizontal, 30)
                    .background(
                        RoundedRectangle(cornerRadius: 20)
                            .fill(Color.white.opacity(0.05))
                            .overlay(
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(Theme.accentYellow.opacity(0.2), lineWidth: 1)
                            )
                    )
                    .padding(.horizontal, 20)
                    
                    // Reset Button
                    Button(action: { showResetAlert = true }) {
                        HStack {
                            Image(systemName: "arrow.counterclockwise")
                            Text("Reset Progress")
                                .font(.system(size: 16, weight: .semibold))
                        }
                        .foregroundColor(.red.opacity(0.8))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(Color.red.opacity(0.1))
                        .cornerRadius(16)
                        .overlay(
                            RoundedRectangle(cornerRadius: 16)
                                .stroke(Color.red.opacity(0.3), lineWidth: 1)
                        )
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 40)
                }
            }
        }
        .alert("Reset Progress", isPresented: $showResetAlert) {
            Button("Cancel", role: .cancel) { }
            Button("Reset", role: .destructive) {
                gameData.resetProgress()
            }
        } message: {
            Text("Are you sure you want to reset all your progress? This cannot be undone.")
        }
        .onAppear {
            withAnimation(.easeOut(duration: 0.8).delay(0.2)) {
                animateChart = true
            }
        }
    }
    
    private func getDayLabel(for index: Int) -> String {
        let days = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"]
        return days[index]
    }
}

struct StatCard: View {
    let icon: String
    let value: String
    let label: String
    let color: Color
    var isWide: Bool = false
    
    @State private var scale: CGFloat = 0.8
    
    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 36))
                .foregroundColor(color)
                .shadow(color: color.opacity(0.5), radius: 10)
            
            Text(value)
                .font(.system(size: 32, weight: .bold))
                .foregroundColor(.white)
            
            Text(label)
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(.white.opacity(0.7))
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 25)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color.white.opacity(0.1))
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(color.opacity(0.3), lineWidth: 1)
                )
        )
        .scaleEffect(scale)
        .onAppear {
            withAnimation(.spring(response: 0.6, dampingFraction: 0.6)) {
                scale = 1.0
            }
        }
    }
}

