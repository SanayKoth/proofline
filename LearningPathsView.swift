//
//  LearningPathsView.swift
//  Proofline
//
//  Created by Sanay Kothalkar on 2026-12-04.
//


import SwiftUI

struct LearningPathsView: View {

    @Environment(\.dismiss) private var dismiss

    let paths = [
        "Computer Science",
        "Backend Engineering",
        "SQL & Databases"
    ]

    // Descriptions for each learning path
    func description(for path: String) -> String {

        if path == "Computer Science" {

            return "Learn programming fundamentals, algorithms, and data structures."

        } else if path == "Backend Engineering" {

            return "Explore servers, APIs, and backend development."

        } else {

            return "Learn databases, SQL queries, and data management."
        }
    }

    // Icons for each path
    func icon(for path: String) -> String {

        if path == "Computer Science" {

            return "chevron.left.forwardslash.chevron.right"

        } else if path == "Backend Engineering" {

            return "server.rack"

        } else {

            return "cylinder.split.1x2"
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
                            Text("Back to home")
                        }
                        .foregroundStyle(Color("InkBlack"))
                        .font(.headline)
                    }

                    // Heading
                    Text("Learning Paths")
                        .font(.system(size: 30, weight: .bold))
                        .foregroundStyle(Color("InkBlack"))

                    Text("Choose an area of computer science to explore.")
                        .foregroundStyle(.secondary)

                    // Display each learning path
                    ForEach(paths, id: \.self) { path in

                        NavigationLink(
                            destination: LessonsView(selectedPath: path)
                        ) {

                            HStack(spacing: 15) {

                                Image(systemName: icon(for: path))
                                    .font(.title2)
                                    .foregroundStyle(Color("InkBlack"))
                                    .frame(width: 45, height: 45)
                                    .background(Color("AccentColor"))
                                    .cornerRadius(10)

                                VStack(alignment: .leading, spacing: 7) {

                                    Text(path)
                                        .font(.headline)
                                        .foregroundStyle(Color("InkBlack"))

                                    Text(description(for: path))
                                        .font(.subheadline)
                                        .foregroundStyle(.secondary)
                                        .multilineTextAlignment(.leading)
                                }

                                Spacer()

                                Image(systemName: "chevron.right")
                                    .foregroundStyle(.secondary)
                            }
                            .padding(18)
                            .background(.white)
                            .cornerRadius(12)
                        }
                    }

                }
                .padding(24)
            }
        }
        .navigationTitle("Learning Paths")
        .navigationBarBackButtonHidden(true)
    }
}

#Preview {
    NavigationStack {
        LearningPathsView()
    }
}
