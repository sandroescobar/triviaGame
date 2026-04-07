import SwiftUI

struct TriviaView: View {
    @StateObject var viewModel = TriviaViewModel()
    let amount: Int
    let difficulty: String

    var body: some View {
        VStack {

            if viewModel.questions.isEmpty {
                ProgressView("Loading...")
                    .onAppear {
                        viewModel.fetchQuestions(amount: amount, difficulty: difficulty)
                    }
            } else {

                ScrollView {
                    VStack(spacing: 20) {

                        ForEach(viewModel.questions) { question in
                            VStack(alignment: .leading, spacing: 15) {

                                Text(question.question)
                                    .font(.headline)

                                ForEach(question.allAnswers, id: \.self) { answer in
                                    Button {
                                        viewModel.selectAnswer(question: question, answer: answer)
                                    } label: {
                                        HStack {
                                            Text(answer)
                                            Spacer()

                                            if viewModel.selectedAnswers[question.id] == answer {
                                                Image(systemName: "checkmark.circle.fill")
                                                    .foregroundColor(.green)
                                            }
                                        }
                                        .padding()
                                        .background(
                                            viewModel.selectedAnswers[question.id] == answer
                                            ? Color.green.opacity(0.2)
                                            : Color(.systemGray6)
                                        )
                                        .cornerRadius(10)
                                    }
                                }

                            }
                            .padding()
                            .background(Color.white)
                            .cornerRadius(15)
                            .shadow(radius: 3)
                        }
                    }
                    .padding()
                }

                Button("Submit") {
                    viewModel.submitAnswers()
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.green)
                .foregroundColor(.white)
                .cornerRadius(12)
                .padding()
            }
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Trivia")
        .navigationDestination(isPresented: $viewModel.isFinished) {
            ResultView(score: viewModel.score, total: viewModel.questions.count)
        }
    }
}





//https://www.loom.com/share/c6da115cfca34f7d9fa10da1705f4a9a
