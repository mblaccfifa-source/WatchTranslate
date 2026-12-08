import SwiftUI

@main
struct WatchTranslateApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {
    @State private var inputText: String = ""
    @State private var translatedText: String = "Nhập từ tiếng Anh bên trên để dịch..."
    @State private var isLoading: Bool = false

    var body: some View {
        ScrollView {
            VStack(spacing: 10) {
                TextField("Nhập tiếng Anh...", text: $inputText)
                    .textFieldStyle(.plain)
                    .padding(6)
                    .background(Color.gray.opacity(0.25))
                    .cornerRadius(8)

                Button(action: translateText) {
                    if isLoading {
                        ProgressView()
                    } else {
                        Text("Dịch sang Tiếng Việt")
                            .font(.footnote)
                            .bold()
                    }
                }
                .tint(.blue)
                .disabled(inputText.trimmingCharacters(in: .whitespaces).isEmpty || isLoading)

                Text(translatedText)
                    .font(.body)
                    .foregroundColor(.green)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.top, 4)
            }
            .padding(.horizontal, 4)
        }
    }

    func translateText() {
        let query = inputText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !query.isEmpty,
              let encoded = query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed),
              let url = URL(string: "https://translate.googleapis.com/translate_a/single?client=gtx&sl=en&tl=vi&dt=t&q=\(encoded)") else {
            return
        }

        isLoading = true
        URLSession.shared.dataTask(with: url) { data, _, error in
            DispatchQueue.main.async {
                isLoading = false
                if let error = error {
                    translatedText = "Lỗi mạng: \(error.localizedDescription)"
                    return
                }
                guard let data = data,
                      let json = try? JSONSerialization.jsonObject(with: data) as? [Any],
                      let sentences = json.first as? [Any] else {
                    translatedText = "Không đọc được kết quả."
                    return
                }
                var result = ""
                for item in sentences {
                    if let pair = item as? [Any], let part = pair.first as? String {
                        result += part
                    }
                }
                translatedText = result.isEmpty ? "Không có bản dịch." : result
            }
        }.resume()
    }
}