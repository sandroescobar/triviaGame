import Foundation

class TriviaViewModel: ObservableObject {
    @Published var questions: [TriviaQuestion] = []
    @Published var selectedAnswers: [UUID: String] = [:]
    @Published var score: Int = 0
    @Published var isFinished = false

    func fetchQuestions(amount: Int, difficulty: String) {
        TriviaService.fetchQuestions(amount: amount, difficulty: difficulty) { questions in
            self.questions = questions
        }
    }

    func selectAnswer(question: TriviaQuestion, answer: String) {
        selectedAnswers[question.id] = answer
    }

    func submitAnswers() {
        score = questions.reduce(0) { result, question in
            result + (selectedAnswers[question.id] == question.correct_answer ? 1 : 0)
        }
        isFinished = true
    }
}
