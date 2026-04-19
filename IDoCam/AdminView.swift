import SwiftUI

struct AdminView: View {
    @State private var uploads: [String] = ["sample-wedding.mov"]

    var body: some View {
        NavigationView {
            List(uploads, id: \.self) { file in
                HStack {
                    Text(file)
                    Spacer()
                    Button("Download") {
                        // TODO: wire Firebase download
                    }
                }
            }
            .navigationTitle("Admin")
        }
    }
}
