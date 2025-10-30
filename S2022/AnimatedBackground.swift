//
//  AnimatedBackground.swift
//  S2022
//
//  Animated Space Background Component
//

import SwiftUI

struct Star: Identifiable {
    let id = UUID()
    var x: CGFloat
    var y: CGFloat
    let size: CGFloat
    let speed: Double
    let brightness: Double
}

struct AnimatedBackground: View {
    @State private var stars: [Star] = []
    @State private var animate = false
    
    let starCount = 50
    
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                Theme.primaryBackground
                    .ignoresSafeArea()
                
                ForEach(stars) { star in
                    Circle()
                        .fill(Theme.accentYellow.opacity(star.brightness))
                        .frame(width: star.size, height: star.size)
                        .position(x: star.x, y: star.y)
                        .blur(radius: star.size / 4)
                }
            }
            .onAppear {
                generateStars(in: geometry.size)
                startAnimation(in: geometry.size)
            }
        }
    }
    
    private func generateStars(in size: CGSize) {
        stars = (0..<starCount).map { _ in
            Star(
                x: CGFloat.random(in: 0...size.width),
                y: CGFloat.random(in: 0...size.height),
                size: CGFloat.random(in: 1...3),
                speed: Double.random(in: 0.5...2),
                brightness: Double.random(in: 0.3...0.9)
            )
        }
    }
    
    private func startAnimation(in size: CGSize) {
        Timer.scheduledTimer(withTimeInterval: 0.05, repeats: true) { _ in
            for i in 0..<stars.count {
                stars[i].y += CGFloat(stars[i].speed)
                if stars[i].y > size.height + 10 {
                    stars[i].y = -10
                    stars[i].x = CGFloat.random(in: 0...size.width)
                }
            }
        }
    }
}

struct ParticleEffect: View {
    @State private var particles: [Particle] = []
    let particleCount = 20
    
    struct Particle: Identifiable {
        let id = UUID()
        var x: CGFloat
        var y: CGFloat
        var opacity: Double
        var scale: CGFloat
    }
    
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                ForEach(particles) { particle in
                    Circle()
                        .fill(Theme.accentYellow)
                        .frame(width: 4, height: 4)
                        .scaleEffect(particle.scale)
                        .opacity(particle.opacity)
                        .position(x: particle.x, y: particle.y)
                }
            }
            .onAppear {
                generateParticles(in: geometry.size)
            }
        }
    }
    
    private func generateParticles(in size: CGSize) {
        particles = (0..<particleCount).map { _ in
            Particle(
                x: CGFloat.random(in: 0...size.width),
                y: CGFloat.random(in: 0...size.height),
                opacity: Double.random(in: 0.2...0.6),
                scale: CGFloat.random(in: 0.5...1.5)
            )
        }
        
        animateParticles(in: size)
    }
    
    private func animateParticles(in size: CGSize) {
        Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { _ in
            for i in 0..<particles.count {
                particles[i].opacity = Double.random(in: 0.2...0.6)
                particles[i].scale = CGFloat.random(in: 0.5...1.5)
            }
        }
    }
}

