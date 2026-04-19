import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            UploadView()
                .tabItem { Label("Upload", systemImage: "square.and.arrow.up") }

            TrainingView()
                .tabItem { Label("Training", systemImage: "play.rectangle") }

            AdminView()
                .tabItem { Label("Admin", systemImage: "tray.full") }
        }
    }
}
