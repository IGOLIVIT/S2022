//
//  GameData.swift
//  S2022
//
//  Game State and Progress Management
//

import SwiftUI
import Combine

class GameData: ObservableObject {
    @Published var hasCompletedOnboarding: Bool = false
    @Published var totalMissions: Int = 0
    @Published var successStreak: Int = 0
    @Published var crystals: Int = 0
    @Published var dailyProgress: [Int] = Array(repeating: 0, count: 7)
    
    init() {
        loadData()
    }
    
    func completeOnboarding() {
        hasCompletedOnboarding = true
        saveData()
    }
    
    func completeMission(success: Bool) {
        print("📊 completeMission called - success: \(success)")
        print("   Before: missions=\(totalMissions), streak=\(successStreak), crystals=\(crystals)")
        
        totalMissions += 1
        if success {
            successStreak += 1
            crystals += 5
            
            // Update daily progress (last 7 days)
            if dailyProgress.count > 0 {
                dailyProgress[dailyProgress.count - 1] += 1
            }
        } else {
            successStreak = 0
        }
        saveData()
        
        print("   After: missions=\(totalMissions), streak=\(successStreak), crystals=\(crystals)")
    }
    
    func resetProgress() {
        totalMissions = 0
        successStreak = 0
        crystals = 0
        dailyProgress = Array(repeating: 0, count: 7)
        saveData()
    }
    
    private func saveData() {
        UserDefaults.standard.set(hasCompletedOnboarding, forKey: "hasCompletedOnboarding")
        UserDefaults.standard.set(totalMissions, forKey: "totalMissions")
        UserDefaults.standard.set(successStreak, forKey: "successStreak")
        UserDefaults.standard.set(crystals, forKey: "crystals")
        UserDefaults.standard.set(dailyProgress, forKey: "dailyProgress")
    }
    
    private func loadData() {
        hasCompletedOnboarding = UserDefaults.standard.bool(forKey: "hasCompletedOnboarding")
        totalMissions = UserDefaults.standard.integer(forKey: "totalMissions")
        successStreak = UserDefaults.standard.integer(forKey: "successStreak")
        crystals = UserDefaults.standard.integer(forKey: "crystals")
        if let saved = UserDefaults.standard.array(forKey: "dailyProgress") as? [Int] {
            dailyProgress = saved
        }
    }
}

struct MiniGame: Identifiable {
    let id = UUID()
    let name: String
    let description: String
    let icon: String
}

let miniGames = [
    MiniGame(name: "Focus Orbit", description: "Keep centered by tapping rhythmically", icon: "circle.circle"),
    MiniGame(name: "Impulse Vector", description: "React when stars align", icon: "star.circle.fill"),
    MiniGame(name: "Constellation Path", description: "Connect stars in order", icon: "sparkles"),
    MiniGame(name: "Zen Meteor Drift", description: "Avoid meteors with swipes", icon: "moonphase.full.moon")
]

