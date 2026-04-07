import SwiftUI

struct ResultView: View {
    let score: Int
    let total: Int

    var body: some View {
        VStack(spacing: 20) {
            Text("Your Score")
                .font(.largeTitle)

            Text("\(score) / \(total)")
                .font(.title)

            NavigationLink("Play Again", destination: OptionsView())
        }
    }
}
