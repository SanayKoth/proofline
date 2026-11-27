//
//  ContentView.swift
//  Proofline
//
//  Created by Sanay Kothalkar on 2026-11-18.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            VStack {
                Spacer()
                // Logo
                VStack(spacing: 16) {
                    Text("{ }")
                        .font(.system(size: 64, weight: .bold, design: .monospaced))
                        .foregroundStyle(Color("AccentColor"))

                    Text("PROOFLINE")
                        .font(.system(size: 32, weight: .bold))
                        .tracking(4)
                        .foregroundStyle(Color("InkBlack"))
                }
                Spacer()
                // Introduction
                VStack(alignment: .leading, spacing: 16) {
                    Text("Code anywhere.")
                        .font(.system(size: 42, weight: .bold))
                        .foregroundStyle(Color("InkBlack"))

                    Text("Learn computer science, AI/ML, backend, frontend, and fullstack development, all on the go.")
                        .font(.system(size: 17))
                        .foregroundStyle(.secondary)
                }
                Spacer()
                // Get Started Button
                NavigationLink(destination: DashboardView()) {
                    Text("Get started")
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundStyle(Color("InkBlack"))
                        .padding(.vertical, 20)
                        .padding(.horizontal, 65)
                        .background(Color("AccentColor"))
                        .cornerRadius(12)
                }

            }
            .padding(30)
            .background(Color("WarmWhite"))
            .toolbar(.hidden, for: .navigationBar)
        }
        .preferredColorScheme(.light)
    }
}

#Preview {
    ContentView()
}
