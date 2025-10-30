//
//  OnboardingView.swift
//  S2022
//
//  Onboarding Screen with 3 Animated Slides
//

import SwiftUI

struct OnboardingView: View {
    @EnvironmentObject var gameData: GameData
    @State private var currentPage = 0
    @State private var showContent = false
    
    var body: some View {
        ZStack {
            AnimatedBackground()
            
            TabView(selection: $currentPage) {
                OnboardingSlide1()
                    .tag(0)
                
                OnboardingSlide2()
                    .tag(1)
                
                OnboardingSlide3(onComplete: {
                    gameData.completeOnboarding()
                })
                .tag(2)
            }
            .tabViewStyle(PageTabViewStyle(indexDisplayMode: .automatic))
            .indexViewStyle(PageIndexViewStyle(backgroundDisplayMode: .always))
        }
        .ignoresSafeArea()
        .onAppear {
            withAnimation(.easeIn(duration: 0.8)) {
                showContent = true
            }
        }
    }
}

struct OnboardingSlide1: View {
    @State private var starOffset: CGFloat = 0
    @State private var textOpacity: Double = 0
    
    var body: some View {
        ZStack {
            // Parallax stars
            ForEach(0..<30, id: \.self) { i in
                Circle()
                    .fill(Theme.accentYellow.opacity(0.7))
                    .frame(width: CGFloat.random(in: 2...4), height: CGFloat.random(in: 2...4))
                    .position(
                        x: CGFloat.random(in: 50...350),
                        y: CGFloat.random(in: 100...700) + starOffset * CGFloat(i % 3)
                    )
            }
            
            VStack(spacing: 40) {
                Spacer()
                
                Image(systemName: "moon.stars.fill")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 120, height: 120)
                    .foregroundColor(Theme.accentYellow)
                    .shadow(color: Theme.accentYellow.opacity(0.5), radius: 20)
                
                VStack(spacing: 16) {
                    Text("Explore the Cosmos")
                        .font(.system(size: 36, weight: .bold))
                        .foregroundColor(.white)
                        .multilineTextAlignment(.center)
                    
                    Text("Within")
                        .font(.system(size: 36, weight: .bold))
                        .foregroundColor(Theme.accentOrange)
                        .multilineTextAlignment(.center)
                }
                .opacity(textOpacity)
                
                Text("Discover the universe of your potential")
                    .font(.system(size: 18, weight: .regular))
                    .foregroundColor(.white.opacity(0.8))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 40)
                    .opacity(textOpacity)
                
                Spacer()
            }
        }
        .onAppear {
            withAnimation(.easeInOut(duration: 1.2)) {
                textOpacity = 1
            }
            
            withAnimation(.linear(duration: 3).repeatForever(autoreverses: false)) {
                starOffset = 10
            }
        }
    }
}

struct OnboardingSlide2: View {
    @State private var shipOffset: CGFloat = -200
    @State private var textOpacity: Double = 0
    @State private var asteroidRotation: Double = 0
    
    var body: some View {
        ZStack {
            // Asteroids
            ForEach(0..<8, id: \.self) { i in
                Circle()
                    .fill(Color.gray.opacity(0.3))
                    .frame(width: CGFloat.random(in: 20...40), height: CGFloat.random(in: 20...40))
                    .position(
                        x: CGFloat.random(in: 50...350),
                        y: CGFloat.random(in: 150...650)
                    )
                    .rotationEffect(.degrees(asteroidRotation))
            }
            
            // Spaceship
            Image(systemName: "airplane")
                .resizable()
                .scaledToFit()
                .frame(width: 80, height: 80)
                .foregroundColor(Theme.accentOrange)
                .rotationEffect(.degrees(-45))
                .shadow(color: Theme.accentOrange.opacity(0.6), radius: 15)
                .offset(x: shipOffset, y: -100)
            
            VStack(spacing: 40) {
                Spacer()
                
                VStack(spacing: 16) {
                    Text("Each Challenge")
                        .font(.system(size: 36, weight: .bold))
                        .foregroundColor(.white)
                        .multilineTextAlignment(.center)
                    
                    Text("Builds Discipline")
                        .font(.system(size: 36, weight: .bold))
                        .foregroundColor(Theme.accentOrange)
                        .multilineTextAlignment(.center)
                }
                .opacity(textOpacity)
                
                Text("Transform obstacles into opportunities")
                    .font(.system(size: 18, weight: .regular))
                    .foregroundColor(.white.opacity(0.8))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 40)
                    .opacity(textOpacity)
                
                Spacer()
                Spacer()
            }
        }
        .onAppear {
            withAnimation(.easeInOut(duration: 1.5)) {
                shipOffset = 100
            }
            
            withAnimation(.easeInOut(duration: 1.2).delay(0.3)) {
                textOpacity = 1
            }
            
            withAnimation(.linear(duration: 4).repeatForever(autoreverses: false)) {
                asteroidRotation = 360
            }
        }
    }
}

struct OnboardingSlide3: View {
    let onComplete: () -> Void
    @State private var glowScale: CGFloat = 1
    @State private var textOpacity: Double = 0
    
    var body: some View {
        VStack(spacing: 50) {
            Spacer()
            
            ZStack {
                // Glowing effect
                Circle()
                    .fill(Theme.accentYellow.opacity(0.3))
                    .frame(width: 150, height: 150)
                    .scaleEffect(glowScale)
                    .blur(radius: 20)
                
                Image(systemName: "sparkles")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 100, height: 100)
                    .foregroundColor(Theme.accentYellow)
            }
            
            VStack(spacing: 16) {
                Text("Start Your")
                    .font(.system(size: 36, weight: .bold))
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)
                
                Text("Astral Journey")
                    .font(.system(size: 36, weight: .bold))
                    .foregroundColor(Theme.accentOrange)
                    .multilineTextAlignment(.center)
            }
            .opacity(textOpacity)
            
            Text("Your path to mastery begins now")
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(.white.opacity(0.8))
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)
                .opacity(textOpacity)
            
            Spacer()
            
            Button(action: onComplete) {
                Text("Begin")
                    .font(.system(size: 24, weight: .bold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 20)
                    .background(Theme.buttonGradient)
                    .cornerRadius(16)
                    .shadow(color: Theme.accentOrange.opacity(0.5), radius: 15, x: 0, y: 5)
            }
            .padding(.horizontal, 40)
            .padding(.bottom, 60)
            .opacity(textOpacity)
        }
        .onAppear {
            withAnimation(.easeInOut(duration: 1.5).repeatForever(autoreverses: true)) {
                glowScale = 1.3
            }
            
            withAnimation(.easeInOut(duration: 1.2)) {
                textOpacity = 1
            }
        }
    }
}

