//
//  ContentView.swift
//  WWDC24-Experiment
//
//  Created by Da Wei Hao on 2025/9/10.
//

import SwiftUI

struct ContentView: View {
    @State private var point: [SIMD2<Float>] = [
        SIMD2<Float>(0.0, 0.0),
        SIMD2<Float>(0.5, 0.0),
        SIMD2<Float>(1.0, 0.0),
        SIMD2<Float>(0.0, 0.5),
        SIMD2<Float>(0.9, 0.3),
        SIMD2<Float>(1.0, 0.5),
        SIMD2<Float>(0.0, 1.0),
        SIMD2<Float>(0.5, 1.0),
        SIMD2<Float>(1.0, 1.0)
    ]
    
    var body: some View {
        MeshGradient(
            width: 3,
            height: 3,
            points: point,
            colors: [
                .black, .black, .black,
                .blue, .blue, .blue,
                .green, .green, .green
            ]
        )
        .ignoresSafeArea()
        .onAppear {
            withAnimation(.easeInOut(duration: 3).repeatForever(autoreverses: true)) {
                point[4] = [0.9, 0.7] // 改變中間的點，製造流動感
            }
        }
    }
}

#Preview {
    ContentView()
}
