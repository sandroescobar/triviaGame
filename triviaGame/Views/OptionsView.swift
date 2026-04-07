import SwiftUI

struct OptionsView: View {
    @State private var questionCount = 10
    @State private var selectedCategory = 9
    @State private var difficulty = "easy"
    @State private var startGame = false

    let difficulties = ["easy", "medium", "hard"]

    var body: some View {
        NavigationStack {
            VStack(spacing: 25) {

                Text("Trivia Game")
                    .font(.largeTitle)
                    .fontWeight(.bold)

                VStack(spacing: 15) {

                    Stepper("Questions: \(questionCount)", value: $questionCount, in: 5...20)

                    Picker("Difficulty", selection: $difficulty) {
                        ForEach(difficulties, id: \.self) {
                            Text($0.capitalized)
                        }
                    }
                    .pickerStyle(.segmented)

                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(15)

                NavigationLink(
                    destination: TriviaView(amount: questionCount, difficulty: difficulty),
                    isActive: $startGame
                ) {
                    EmptyView()
                }

                Button("Start Trivia") {
                    startGame = true
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.green)
                .foregroundColor(.white)
                .cornerRadius(12)
                .font(.headline)

                Spacer()
            }
            .padding()
        }
    }
}
