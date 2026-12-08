import SwiftUI

@main
struct CompanionApp: App {
    var body: some Scene {
        WindowGroup {
            VStack(spacing: 12) {
                Text("App Dịch Apple Watch")
                    .font(.headline)
                Text("Mở ứng dụng Watch trên iPhone, cuộn xuống dưới cùng và bấm Cài đặt để đẩy sang đồng hồ.")
                    .font(.caption)
                    .multilineTextAlignment(.center)
                    .padding()
            }
        }
    }
}