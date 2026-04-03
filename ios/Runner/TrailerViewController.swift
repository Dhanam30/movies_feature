import UIKit
import WebKit

class TrailerViewController: UIViewController {

    var movieTitle: String = ""
    var webView: WKWebView!

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .white

        // ✅ Title
        self.title = movieTitle

        // ✅ Back button
        self.navigationItem.leftBarButtonItem = UIBarButtonItem(
            barButtonSystemItem: .close,
            target: self,
            action: #selector(goBack)
        )

        // ✅ WebView with SAFE AREA (IMPORTANT)
        webView = WKWebView()
        webView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(webView)

        NSLayoutConstraint.activate([
            webView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            webView.leftAnchor.constraint(equalTo: view.leftAnchor),
            webView.rightAnchor.constraint(equalTo: view.rightAnchor),
            webView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])

        // ✅ Load URL
        let query = movieTitle.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
        let url = URL(string: "https://www.youtube.com/results?search_query=\(query)+trailer")!
        webView.load(URLRequest(url: url))
    }

    @objc func goBack() {
        dismiss(animated: true)
    }
}
