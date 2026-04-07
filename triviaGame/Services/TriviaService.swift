import Foundation

class TriviaService {
    static func fetchQuestions(amount: Int, difficulty: String, completion: @escaping ([TriviaQuestion]) -> Void) {
        let urlString = "https://opentdb.com/api.php?amount=\(amount)&difficulty=\(difficulty)&type=multiple"

        guard let url = URL(string: urlString) else { return }

        URLSession.shared.dataTask(with: url) { data, _, _ in
            guard let data = data else { return }

            do {
                let decoded = try JSONDecoder().decode(TriviaResponse.self, from: data)
                DispatchQueue.main.async {
                    completion(decoded.results)
                }
            } catch {
                print("Error decoding:", error)
            }
        }.resume()
    }
}
