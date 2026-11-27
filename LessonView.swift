//
//  LessonView.swift
//  Proofline
//
//  Created by Sanay Kothalkar on 2026-11-14.
//

import SwiftUI
struct LessonView: View {
    //defining all questions, answers, and correct answers
    let selectedPath: String
    @Binding var lessonCompleted: Bool
    @State private var selectedAnswer: String? = nil
    @State private var answerChecked = false
    // Choosing question based on choice
    var question: String {
        if selectedPath == "Computer Science" {
            return "What is an algorithm?"
        } else if selectedPath == "Backend Engineering" {
            return "What is an API used for?"
        } else {
            return "What does SELECT do in SQL?"
        }
    }
    // Hard coding answer Choices (for now)
    var answers: [String] {
        if selectedPath == "Computer Science" {
            return [
                "A type of computer",
                "A set of steps for solving a problem",
                "A programming language"
            ]
        } else if selectedPath == "Backend Engineering" {
            return [
                "To let software systems communicate",
                "To design website layouts",
                "To create computer hardware"
            ]
        } else {
            return [
                "Retrieve data from a table",
                "Delete an entire database",
                "Create a programming language"
            ]
        }
    }

    // Correct Answer

    var correctAnswer: String {

        if selectedPath == "Computer Science" {
            return "A set of steps for solving a problem"

        } else if selectedPath == "Backend Engineering" {
            return "To let software systems communicate"

        } else {
            return "Retrieve data from a table"
        }
    }

    var body: some View {
        ZStack {
            Color("WarmWhite")
                .ignoresSafeArea()
            ScrollView {
                VStack(alignment: .leading, spacing: 25) {
                    // Lesson Information
                    Text(selectedPath.uppercased())
                        .font(.caption.bold())
                        .tracking(2)
                        .foregroundStyle(.secondary)
                    ProgressView(value: 0.5)
                        .tint(Color("AccentColor"))

                    // Question

                    Text("Test your knowledge.")
                        .font(.system(size: 28, weight: .bold))
                        .foregroundStyle(Color("InkBlack"))

                    Text(question)
                        .font(.system(size: 19, weight: .semibold))
                        .foregroundStyle(Color("InkBlack"))

                    Text("Select the correct answer.")
                        .foregroundStyle(.secondary)

                    // Answer Choices

                    VStack(spacing: 12) {

                        ForEach(answers, id: \.self) { answer in

                            Button {

                                selectedAnswer = answer
                                answerChecked = false

                            } label: {

                                HStack {

                                    Text(answer)

                                    Spacer()

                                    if selectedAnswer == answer {
                                        Image(systemName: "checkmark.circle.fill")
                                    }
                                }
                                .foregroundStyle(Color("InkBlack"))
                                .padding(17)
                                .background(
                                    selectedAnswer == answer ?
                                    Color("AccentColor").opacity(0.5) :
                                    Color.white
                                )
                                .cornerRadius(12)
                            }
                        }
                    }

                    // Answer Feedback
                    if answerChecked {
                        if selectedAnswer == correctAnswer {
                            Text("Correct!")
                                .font(.title3.bold())
                            Text("Great work! You selected the correct answer.")
                            if lessonCompleted {
                                Text("You've already completed this lesson!")
                            } else {
                                Button {
                                    lessonCompleted = true
                                } label: {
                                    Text("Complete lesson")
                                        .font(.headline)
                                        .foregroundStyle(Color("InkBlack"))
                                        .padding(20)
                                        .background(Color("AccentColor"))
                                        .cornerRadius(12)
                                }
                            }

                        } else {
                            Text("Try again.")
                                .font(.headline)
                            Button {
                                selectedAnswer = nil
                                answerChecked = false
                            } label: {
                                Text("Try again")
                                    .font(.headline)
                                    .foregroundStyle(Color("InkBlack"))
                                    .padding(20)
                                    .background(Color("AccentColor"))
                                    .cornerRadius(12)
                            }
                        }
                    } else {
                        // Check Answer Button
                        Button {
                            answerChecked = true
                        } label: {
                            Text("Check answer")
                                .font(.headline)
                                .foregroundStyle(Color("InkBlack"))
                                .padding(20)
                                .background(Color("AccentColor"))
                                .cornerRadius(12)
                        }
                        .disabled(selectedAnswer == nil)
                    }
                }
                .padding(24)
            }
        }
        .navigationTitle("Lesson")
    }
}
#Preview {
    NavigationStack {
        LessonView(
            selectedPath: "Computer Science",
            lessonCompleted: .constant(false)
        )
    }
}
