//
//  CodingChallengeView.swift
//  Proofline
//
//  Created by Sanay Kothalkar on 2026-12-08.
//


import SwiftUI

struct CodingChallengeView: View {
    @Environment(\.dismiss) private var dismiss//gives acces to SwiftUI dismiss action
    
    @State private var selectedAnswer: String? = nil

    @State private var answerChecked = false

    @AppStorage("prooflineXP") private var xp = 0

    @AppStorage("prooflineChallengeCompleted") private var challengeCompleted = false

    // Code the user needs to understand
    let codeExample = """
    numbers = [2, 4, 6]
    total = 0

    for number in numbers:
        total += number

    print(total)
    """

    // Possible outputs
    let answers = ["6", "12", "24"]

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
                            Text("Back to dashboard")
                        }
                        .font(.headline)
                        .foregroundStyle(Color("InkBlack"))
                    }

                    // Heading
                    Text("CODING CHALLENGE")
                        .font(.caption.bold())
                        .tracking(2)
                        .foregroundStyle(.secondary)

                    Text("Predict the output.")
                        .font(.largeTitle.bold())
                        .foregroundStyle(Color("InkBlack"))

                    Text("Read the Python code and determine what will be printed.")
                        .foregroundStyle(.secondary)

                    // Code example
                    VStack(alignment: .leading, spacing: 10) {

                        Text("PYTHON")
                            .font(.caption.bold())
                            .tracking(2)

                        Text(codeExample)
                            .font(.system(.body, design: .monospaced))
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }
                    .foregroundStyle(Color("InkBlack"))
                    .padding(20)
                    .background(.white)
                    .cornerRadius(12)

                    // Question
                    Text("What is the output?")
                        .font(.title3.bold())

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
                            .font(.headline)
                            .foregroundStyle(Color("InkBlack"))
                            .padding(18)
                            .background(
                                selectedAnswer == answer ?
                                Color("AccentColor").opacity(0.5) :
                                Color.white
                            )
                            .cornerRadius(12)
                        }
                    }

                    // Answer feedback
                    if answerChecked {

                        if selectedAnswer == "12" {

                            Text("Correct!")
                                .font(.title2.bold())
                                .foregroundStyle(.green)

                            if challengeCompleted {

                                Text("You've already completed this challenge!")

                            } else {

                                Button {

                                    xp += 15
                                    challengeCompleted = true

                                } label: {

                                    Text("Complete challenge (+15 XP)")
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
        .navigationTitle("Challenge")
    }
}

#Preview {
    NavigationStack {
        CodingChallengeView()
    }
}
