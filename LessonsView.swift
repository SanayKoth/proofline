//
//  LessonsView.swift
//  Proofline
//
//  Created by Sanay Kothalkar on 2026-12-08.
//


import SwiftUI

struct LessonsView: View {

    @Environment(\.dismiss) private var dismiss

    let selectedPath: String

    // Tracks whether the available sample lesson is completed
    @State private var lessonCompleted = false

    // Lesson titles depend on the selected learning path
    var lessonTitles: [String] {

        if selectedPath == "Computer Science" {

            return [
                "Introduction to Algorithms",
                "Variables and Data Types",
                "Loops and Iteration"
            ]

        } else if selectedPath == "Backend Engineering" {

            return [
                "Introduction to APIs",
                "How Servers Work",
                "HTTP Requests"
            ]

        } else {

            return [
                "Introduction to SQL",
                "Retrieving Data",
                "Filtering Records"
            ]
        }
    }

    var body: some View {

        ZStack {

            Color("WarmWhite")
                .ignoresSafeArea()

            ScrollView {

                VStack(alignment: .leading, spacing: 25) {

                    // Back button
                    Button {
                        dismiss()
                    } label: {

                        HStack(spacing: 8) {
                            Image(systemName: "chevron.left")
                            Text("Back to learning paths")
                        }
                        .foregroundStyle(Color("InkBlack"))
                        .font(.headline)
                    }

                    // Heading
                    Text(selectedPath)
                        .font(.system(size: 28, weight: .bold))
                        .foregroundStyle(Color("InkBlack"))

                    Text("Explore the lessons in this learning path.")
                        .foregroundStyle(.secondary)

                    // Lesson list
                    ForEach(lessonTitles.indices, id: \.self) { index in

                        if index == 0 {

                            // First lesson is available
                            NavigationLink(
                                destination: LessonView(
                                    selectedPath: selectedPath,
                                    lessonCompleted: $lessonCompleted
                                )
                            ) {

                                HStack(spacing: 15) {

                                    Image(systemName: "play.circle.fill")
                                        .font(.title)
                                        .foregroundStyle(Color("AccentColor"))

                                    VStack(alignment: .leading, spacing: 6) {

                                        Text("LESSON 01")
                                            .font(.caption.bold())
                                            .tracking(1)

                                        Text(lessonTitles[index])
                                            .font(.headline)
                                            .foregroundStyle(Color("InkBlack"))

                                        Text(lessonCompleted ? "Completed" : "Start learning")
                                            .font(.subheadline)
                                            .foregroundStyle(.secondary)
                                    }

                                    Spacer()

                                    Image(systemName: "chevron.right")
                                        .foregroundStyle(.secondary)
                                }
                                .foregroundStyle(Color("InkBlack"))
                                .padding(18)
                                .background(.white)
                                .cornerRadius(12)
                            }

                        } else {

                            // Other lessons are not available yet
                            HStack(spacing: 15) {

                                Image(systemName: "lock.circle")
                                    .font(.title)
                                    .foregroundStyle(.secondary)

                                VStack(alignment: .leading, spacing: 6) {

                                    Text("LESSON 0\(index + 1)")
                                        .font(.caption.bold())
                                        .tracking(1)

                                    Text(lessonTitles[index])
                                        .font(.headline)
                                        .foregroundStyle(Color("InkBlack"))

                                    Text("Coming soon")
                                        .font(.subheadline)
                                        .foregroundStyle(.secondary)
                                }

                                Spacer()

                                Image(systemName: "lock.fill")
                                    .foregroundStyle(.secondary)
                            }
                            .padding(18)
                            .background(.white)
                            .cornerRadius(12)
                            .opacity(0.7)
                        }
                    }

                }
                .padding(24)
            }
        }
        .navigationTitle("Lessons")
        .navigationBarBackButtonHidden(true)
    }
}

#Preview {
    NavigationStack {
        LessonsView(selectedPath: "Computer Science")
    }
}
