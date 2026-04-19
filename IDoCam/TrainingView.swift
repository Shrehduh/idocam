import SwiftUI

struct TrainingView: View {
    let items = [
        "How to film stable footage",
        "Best lighting for ceremony shots",
        "Upload workflow"
    ]

    var body: some View {
        NavigationView {
            List(items, id: \.self) { item in
                Text(item)
            }
            .navigationTitle("Training")
        }
    }
}
