//
//  DashboardView.swift
//  Proofline
//
//  Created by Sanay Kothalkar on 2026-11-14.
//




import SwiftUI

struct DashboardView: View {

    @AppStorage("prooflineXP") private var xp = 0

    @AppStorage("prooflineCompletedPaths") private var completedPaths = ""

    @AppStorage("prooflineChallengeCompleted") private var challengeCompleted = false

    // Calculate completed learning paths
    var completedCount: Int {
        if completedPaths.isEmpty {
            return 0
        }

        return completedPaths.split(separator: ",").count
    }

    // Calculate the user's level
    var level: Int {
        return (xp / 100) + 1
    }

    // XP progress towards next level
    var levelProgress: Double {
        return Double(xp % 100) / 100
    }

    var body: some View {

        ZStack {

            Color("WarmWhite")
                .ignoresSafeArea()

            ScrollView {

                VStack(alignment: .leading, spacing: 25) {

                    // Header
                    HStack {

                        VStack(alignment: .leading, spacing: 4) {

                            Text("PROOFLINE") //faint logo
                                .font(.caption.bold())
                                .tracking(3)
                                .foregroundStyle(.secondary)

                            Text("Your learning space.")
                                .font(.title2.bold())
                                .foregroundStyle(Color("InkBlack"))
                        }

                        Spacer()

                        Image(systemName: "brain.head.profile") //cool logo
                            .font(.title2)
                            .foregroundStyle(Color("InkBlack"))
                            .frame(width: 48, height: 48)
                            .background(.white)
                            .clipShape(Circle())
                    }

                    // Main XP Card
                    VStack(alignment: .leading, spacing: 20) {
                        //first half of it
                        HStack {

                            VStack(alignment: .leading, spacing: 6) {

                                Text("YOUR JOURNEY")
                                    .font(.caption.bold())
                                    .tracking(2)
                                    .foregroundStyle(.white.opacity(0.7))

                                Text("Keep building.")
                                    .font(.largeTitle.bold())
                                    .foregroundStyle(.white)
                            }

                            Spacer()

                            Image(systemName: "sparkles")
                                .font(.system(size: 35))
                                .foregroundStyle(Color("AccentColor"))
                        }

                        Divider()
                            .overlay(.white.opacity(0.2))
                        //second half of it 
                        HStack(alignment: .center) {

                            VStack(alignment: .leading, spacing: 5) {

                                Text("TOTAL EXPERIENCE")
                                    .font(.caption.bold())
                                    .foregroundStyle(.white.opacity(0.7))

                                HStack(alignment: .firstTextBaseline, spacing: 5) {

                                    Text("\(xp)")
                                        .font(.system(size: 38, weight: .bold))

                                    Text("XP")
                                        .font(.headline)
                                }
                                .foregroundStyle(.white)
                            }

                            Spacer()

                            VStack(spacing: 5) {

                                Image(systemName: "star.fill")
                                    .font(.title)
                                    .foregroundStyle(Color("AccentColor"))

                                Text("LEVEL \(level)")
                                    .font(.caption.bold())
                                    .foregroundStyle(.white)
                            }
                        }

                        VStack(alignment: .leading, spacing: 8) {

                            HStack {

                                Text("NEXT LEVEL")

                                Spacer()

                                Text("\(xp % 100) / 100 XP")
                            }
                            .font(.caption.bold())
                            .foregroundStyle(.white.opacity(0.7))

                            ProgressView(value: levelProgress)
                                .tint(Color("AccentColor"))
                        }
                    }
                    .padding(24)
                    .background(Color("InkBlack"))
                    .cornerRadius(20)

                    // Statistics
                    HStack(spacing: 15) {

                        VStack(alignment: .leading, spacing: 10) {

                            Image(systemName: "book.closed.fill")
                                .font(.title2)
                                .foregroundStyle(Color("AccentColor"))

                            Text("\(completedCount)/3")
                                .font(.title.bold())
                                .foregroundStyle(Color("InkBlack"))

                            Text("Paths completed")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(18)
                        .background(.white)
                        .cornerRadius(15)

                        VStack(alignment: .leading, spacing: 10) {

                            Image(systemName: "terminal.fill")
                                .font(.title2)
                                .foregroundStyle(Color("AccentColor"))

                            Text(challengeCompleted ? "1" : "0")
                                .font(.title.bold())
                                .foregroundStyle(Color("InkBlack"))

                            Text("Challenges completed")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(18)
                        .background(.white)
                        .cornerRadius(15)
                    }

                    // Learning Section
                    VStack(alignment: .leading, spacing: 15) {

                        HStack {

                            Text("Continue learning")
                                .font(.title2.bold())
                                .foregroundStyle(Color("InkBlack"))

                            Spacer()

                            Image(systemName: "arrow.up.right")
                                .foregroundStyle(.secondary)
                        }

                        NavigationLink(destination: LearningPathsView()) {

                            HStack(spacing: 15) {

                                Image(systemName: "book.fill")
                                    .font(.title)
                                    .foregroundStyle(Color("InkBlack"))
                                    .frame(width: 55, height: 55)
                                    .background(Color("AccentColor"))
                                    .cornerRadius(12)

                                VStack(alignment: .leading, spacing: 5) {

                                    Text("Explore learning paths")
                                        .font(.headline)
                                        .foregroundStyle(Color("InkBlack"))

                                    Text("Find something new to learn.")
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }

                                Spacer()

                                Image(systemName: "chevron.right")
                                    .foregroundStyle(.secondary)
                            }
                            .padding(18)
                            .background(.white)
                            .cornerRadius(15)
                        }
                    }

                    // Challenge Section
                    VStack(alignment: .leading, spacing: 15) {

                        Text("Put your skills to work.")
                            .font(.title2.bold())
                            .foregroundStyle(Color("InkBlack"))

                        NavigationLink(destination: CodingChallengeView()) {

                            VStack(alignment: .leading, spacing: 15) {

                                HStack {

                                    Image(systemName: "chevron.left.forwardslash.chevron.right")
                                        .font(.title2)
                                        .foregroundStyle(Color("AccentColor"))

                                    Spacer()

                                    Image(systemName: "arrow.up.right")
                                        .foregroundStyle(.white)
                                }

                                Text("Coding challenges")
                                    .font(.title3.bold())
                                    .foregroundStyle(.white)

                                Text("Apply what you've learned through interactive programming exercises.")
                                    .font(.subheadline)
                                    .foregroundStyle(.white.opacity(0.7))

                                Text(challengeCompleted ? "CHALLENGE COMPLETED" : "START CHALLENGE")
                                    .font(.caption.bold())
                                    .tracking(1)
                                    .foregroundStyle(Color("AccentColor"))
                            }
                            .padding(22)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color("InkBlack"))
                            .cornerRadius(18)
                        }
                    }

                }
                .padding(22)
            }
        }
        .navigationTitle("Home")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        DashboardView()
    }
}
