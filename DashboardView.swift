//
//  DashboardView.swift
//  Proofline
//
//  Created by Sanay Kothalkar on 2026-11-14.
//


import SwiftUI

struct DashboardView: View {

    @State private var selectedPath = "Computer Science"

    @AppStorage("prooflineXP") private var xp = 0

    @AppStorage("prooflineCompletedPaths") private var completedPaths = ""

    let paths = [
        "Computer Science",
        "Backend Engineering",
        "SQL & Databases"
    ]

    // Count how many paths have been completed
    var completedCount: Int {
        if completedPaths.isEmpty {
            return 0
        }

        return completedPaths.split(separator: ",").count
    }

    // Calculate overall progress
    var progress: Double {
        return Double(completedCount) / Double(paths.count)
    }

    var body: some View {

        ZStack {

            Color("WarmWhite")
                .ignoresSafeArea()

            ScrollView {

                VStack(alignment: .leading, spacing: 25) {

                    // Welcome
                    Text("Welcome.")
                        .font(.system(size: 27, weight: .bold))
                        .foregroundStyle(Color("InkBlack"))

                    Text("What would you like to learn today?")
                        .foregroundStyle(.secondary)

                    // XP display
                    HStack {
                        VStack(alignment: .leading) {
                            Text("YOUR XP")
                                .font(.caption.bold())

                            Text("\(xp) XP")
                                .font(.title.bold())
                        }

                        Spacer()

                        Image(systemName: "star.fill")
                            .font(.largeTitle)
                            .foregroundStyle(Color("AccentColor"))
                    }
                    .padding(20)
                    .background(.white)
                    .cornerRadius(12)

                    // Progress
                    VStack(alignment: .leading, spacing: 12) {

                        Text("YOUR PROGRESS")
                            .font(.caption.bold())
                            .tracking(2)

                        Text("\(completedCount) of \(paths.count) paths completed")

                        ProgressView(value: progress)
                            .tint(Color("AccentColor"))
                    }
                    .padding(20)
                    .background(.white)
                    .cornerRadius(12)

                    // Learning Paths
                    Text("Choose your learning path")
                        .font(.system(size: 21, weight: .bold))
                        .foregroundStyle(Color("InkBlack"))

                    ForEach(paths, id: \.self) { path in

                        Button {

                            selectedPath = path

                        } label: {

                            HStack {

                                Text(path)

                                Spacer()

                                if selectedPath == path {
                                    Image(systemName: "checkmark.circle.fill")
                                } else {
                                    Image(systemName: "circle")
                                }
                            }
                            .foregroundStyle(Color("InkBlack"))
                            .padding(18)
                            .background(
                                selectedPath == path ?
                                Color("AccentColor").opacity(0.5) :
                                Color.white
                            )
                            .cornerRadius(12)
                        }
                    }

                    // Selected Path Information
                    VStack(alignment: .leading, spacing: 10) {

                        Text("SELECTED PATH")
                            .font(.caption.bold())
                            .tracking(2)

                        Text(selectedPath)
                            .font(.title3.bold())

                        if selectedPath == "Computer Science" {

                            Text("Learn programming fundamentals, algorithms, and data structures.")

                        } else if selectedPath == "Backend Engineering" {

                            Text("Explore servers, APIs, and backend development.")

                        } else {

                            Text("Learn databases, SQL queries, and data management.")
                        }
                    }
                    .foregroundStyle(Color("InkBlack"))

                    // Start Lesson
                    NavigationLink(destination: LessonView(selectedPath: selectedPath)) {

                        HStack {
                            Text("Start learning")
                            Spacer()
                            Image(systemName: "arrow.right")
                        }
                        .font(.headline)
                        .foregroundStyle(Color("InkBlack"))
                        .padding(20)
                        .background(Color("AccentColor"))
                        .cornerRadius(12)
                    }

                    // Coding Challenge
                    NavigationLink(destination: CodingChallengeView()) {

                        HStack {
                            VStack(alignment: .leading, spacing: 5) {
                                Text("Coding challenge")
                                    .font(.headline)

                                Text("Test your programming knowledge")
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                            }

                            Spacer()

                            Image(systemName: "chevron.right")
                        }
                        .foregroundStyle(Color("InkBlack"))
                        .padding(20)
                        .background(.white)
                        .cornerRadius(12)
                    }
                }
                .padding(24)
            }
        }
        .navigationTitle("Home")
    }
}

#Preview {
    NavigationStack {
        DashboardView()
    }
}
