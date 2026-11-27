//
//  DashboardView.swift
//  Proofline
//
//  Created by Sanay Kothalkar on 2026-11-14.
//


import SwiftUI

struct DashboardView: View {
    @State private var selectedPath = "Computer Science"
    @State private var lessonCompleted = false
    let paths = [
        "Computer Science",
        "Backend Engineering",
        "SQL & Databases"
    ]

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

                    // Progress
                    VStack(alignment: .leading, spacing: 12) {

                        Text("YOUR PROGRESS")
                            .font(.caption.bold())
                            .tracking(2)

                        if lessonCompleted {
                            Text("lesson completed!")
                        } else {
                            Text("Your journey starts here.")
                        }

                        ProgressView(value: lessonCompleted ? 1 : 0)
                            .tint(Color("AccentColor"))
                    }
                    .padding(20)
                    .background(.white)
                    .cornerRadius(12)

                    // Learning Paths
                    Text("Choose your learning path")
                        .font(.system(size: 21, weight: .bold))
                        .foregroundStyle(Color("InkBlack"))
                    
                    //Make buttons for each path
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

                    // Different UI for each path chosen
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
                    // Moving to the correct lesson:
                    NavigationLink(destination: LessonView(
                        selectedPath: selectedPath,
                        lessonCompleted: $lessonCompleted
                    )) {
                        HStack {
                            Text("Start sample lesson")
                            Spacer()
                            Image(systemName: "arrow.right")
                        }
                        .font(.headline)
                        .foregroundStyle(Color("InkBlack"))
                        .padding(20)
                        .background(Color("AccentColor"))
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
