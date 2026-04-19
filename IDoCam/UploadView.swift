import SwiftUI
import PhotosUI

struct UploadView: View {
    @State private var pickerItem: PhotosPickerItem?
    @State private var selectedName: String = "No video selected"

    var body: some View {
        NavigationView {
            VStack(spacing: 16) {
                Text("I Do Cam")
                    .font(.largeTitle).bold()

                PhotosPicker(selection: $pickerItem, matching: .videos) {
                    Text("Select Video")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(.blue)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                }
                .onChange(of: pickerItem) { _, _ in
                    selectedName = "Video selected"
                }

                Text(selectedName).font(.caption).foregroundColor(.secondary)

                Button("Upload to Firebase") {
                    // TODO: wire Firebase Storage upload
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(.green)
                .foregroundColor(.white)
                .cornerRadius(12)

                Spacer()
            }
            .padding()
            .navigationTitle("Upload")
        }
    }
}
