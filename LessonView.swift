//
//  LessonView.swift
//  Proofline
//
//  Created by Sanay Kothalkar on 2026-11-14.
//

import SwiftUI

struct LessonView: View {
    @Environment(\.dismiss) private var dismiss
    
    let selectedPath: String
    
    @Binding var lessonCompleted: Bool

    @AppStorage("prooflineXP") private var xp = 0

    @AppStorage("prooflineCompletedPaths") private var completedPaths = ""

    @State private var selectedAnswer: String? = nil

    @State private var answerChecked = false

    // Check whether the user has completed this path before
    var pathAlreadyCompleted: Bool {
        return completedPaths.split(separator: ",").map(String.init).contains(selectedPath)
    }

    // Lesson explanations
    var explanation: String {

        if selectedPath == "Computer Science" {

            return "An algorithm is a set of instructions used to solve a problem. Algorithms are important because they help computers perform tasks in a logical and organized way."

        } else if selectedPath == "Backend Engineering" {

            return "An API (Application Programming Interface) allows different software systems to communicate. For example, a mobile app can use an API to request information from a server."

        } else {

            return "SQL is a language used to communicate with databases. The SELECT command allows you to retrieve specific information stored inside a database table."
        }
    }

    // Example code
    var codeExample: String {

        if selectedPath == "Computer Science" {

            return """
            Step 1: Start
            Step 2: Add two numbers
            Step 3: Display the result
            Step 4: End
            """

        } else if selectedPath == "Backend Engineering" {

            return """
            GET /users

            Response:
            [
                "Alex",
                "John",
                "Sarah"
            ]
            """

        } else {

            return """
            SELECT *
            FROM Students;
            """
        }
    }

    // Lesson question
    var question: String {

        if selectedPath == "Computer Science" {

            return "What is an algorithm?"

        } else if selectedPath == "Backend Engineering" {

            return "What is an API used for?"

        } else {

            return "What does SELECT do in SQL?"
        }
    }

    // Answer choices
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

    // Correct answer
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

                    // Lesson heading
                    Text(selectedPath.uppercased())
                        .font(.caption.bold())
                        .tracking(2)
                        .foregroundStyle(.secondary)

                    ProgressView(
                        value: pathAlreadyCompleted ? 1 :
                        (answerChecked ? 0.75 : 0.5)
                    )
                    .tint(Color("AccentColor"))

                    // Learning Material
                    VStack(alignment: .leading, spacing: 15) {

                        Text("LEARN")
                            .font(.caption.bold())
                            .tracking(2)

                        Text(explanation)
                            .font(.body)

                        Text("EXAMPLE")
                            .font(.caption.bold())
                            .tracking(2)

                        Text(codeExample)
                            .font(.system(.body, design: .monospaced))
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding()
                            .background(Color("WarmWhite"))
                            .cornerRadius(10)

                    }
                    .foregroundStyle(Color("InkBlack"))
                    .padding(20)
                    .background(.white)
                    .cornerRadius(12)

                    // Quiz
                    VStack(alignment: .leading, spacing: 15) {

                        Button {
                            dismiss()
                        } label: {
                            HStack {
                                Image(systemName: "chevron.left")
                                Text("Back to lessons")
                            }
                            .foregroundStyle(Color("InkBlack"))
                            .font(.headline)
                        }
                        
                        Text("TEST YOUR KNOWLEDGE")
                            .font(.caption.bold())
                            .tracking(2)

                        Text(question)
                            .font(.title3.bold())

                        Text("Select the correct answer.")
                            .foregroundStyle(.secondary)

                        // Answer choices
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
                                    Color("WarmWhite")
                                )
                                .cornerRadius(10)
                            }
                        }
                    }

                    // Feedback
                    if answerChecked {

                        if selectedAnswer == correctAnswer {

                            Text("Correct!")
                                .font(.title2.bold())
                                .foregroundStyle(.green)

                            if pathAlreadyCompleted {

                                Text("You've already completed this learning path!")

                            } else {

                                Button {

                                    completedPaths += completedPaths.isEmpty ?
                                    selectedPath : "," + selectedPath

                                    xp += 10

                                } label: {

                                    Text("Complete lesson (+10 XP)")
                                        .font(.headline)
                                        .foregroundStyle(Color("InkBlack"))
                                        .padding(20)
                                        .frame(maxWidth: .infinity)
                                        .background(Color("AccentColor"))
                                        .cornerRadius(12)
                                }
                            }

                        } else {

                            Text("Not quite. Try again.")
                                .font(.headline)

                            Button("Try again") {

                                selectedAnswer = nil
                                answerChecked = false
                            }
                        }

                    } else {

                        Button {

                            answerChecked = true

                        } label: {

                            Text("Check answer")
                                .font(.headline)
                                .foregroundStyle(Color("InkBlack"))
                                .padding(20)
                                .frame(maxWidth: .infinity)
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
