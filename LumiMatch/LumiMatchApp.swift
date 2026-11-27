import SwiftUI
import WebKit

@main
struct LumiMatchApp: App {
    var body: some Scene {
        WindowGroup {
            GameView()
                .background(Color(red: 248/255, green: 245/255, blue: 238/255))
                .preferredColorScheme(.light)
        }
    }
}

/// Bundled offline game; the default website data store persists best scores.
struct GameView: UIViewRepresentable {
    func makeUIView(context: Context) -> WKWebView {
        let view = WKWebView(frame: .zero)
        view.isOpaque = false
        view.backgroundColor = UIColor(red: 248/255, green: 245/255, blue: 238/255, alpha: 1)
        view.scrollView.backgroundColor = view.backgroundColor
        view.scrollView.contentInsetAdjustmentBehavior = .never
        view.scrollView.bounces = false
        if let url = Bundle.main.url(forResource: "index", withExtension: "html", subdirectory: "Web") {
            view.loadFileURL(url, allowingReadAccessTo: url.deletingLastPathComponent())
        }
        return view
    }
    func updateUIView(_ uiView: WKWebView, context: Context) {}
}
