import UIKit
import WebKit

/// Sert les fichiers web embarqués via un schéma custom
/// `pixelmessages://localhost/…`.
///
/// Pourquoi pas file:// ? Dans WKWebView, file:// n'est pas un
/// contexte sécurisé fiable : `crypto.subtle` (WebCrypto, indispensable
/// au chiffrement de bout en bout) peut y être absent et localStorage
/// y est capricieux. Un schéma custom servi par WKURLSchemeHandler
/// avec un hôte `localhost` est traité comme un contexte sécurisé par
/// WebKit (même principe que capacitor://localhost de Capacitor,
/// vérifié en pratique) : crypto.subtle et localStorage fonctionnent,
/// et l'origine stable conserve les données entre les lancements.
/// Le schéma `https` lui-même ne peut pas être intercepté (réservé
/// par WKWebView), d'où le schéma custom.
final class LocalSchemeHandler: NSObject, WKURLSchemeHandler {
    private let mimeTypes: [String: String] = [
        "html": "text/html; charset=utf-8",
        "js": "text/javascript; charset=utf-8",
        "css": "text/css; charset=utf-8",
        "png": "image/png",
        "jpg": "image/jpeg",
        "svg": "image/svg+xml",
        "json": "application/json",
        "webmanifest": "application/manifest+json"
    ]

    func webView(_ webView: WKWebView, start urlSchemeTask: WKURLSchemeTask) {
        guard let url = urlSchemeTask.request.url else {
            urlSchemeTask.didFailWithError(URLError(.badURL))
            return
        }
        var path = url.path
        if path.isEmpty || path == "/" { path = "/index.html" }
        // Anti path-traversal : nom de fichier simple uniquement.
        let fileName = (path as NSString).lastPathComponent
        guard !fileName.isEmpty,
              let fileURL = Bundle.main.url(forResource: fileName, withExtension: nil, subdirectory: "Web")
                ?? Bundle.main.url(forResource: (fileName as NSString).deletingPathExtension,
                                   withExtension: (fileName as NSString).pathExtension,
                                   subdirectory: "Web"),
              let data = try? Data(contentsOf: fileURL) else {
            let response = HTTPURLResponse(url: url, statusCode: 404,
                                           httpVersion: "HTTP/1.1",
                                           headerFields: ["Content-Type": "text/plain"])!
            urlSchemeTask.didReceive(response)
            urlSchemeTask.didReceive(Data("Not found".utf8))
            urlSchemeTask.didFinish()
            return
        }
        let ext = (fileName as NSString).pathExtension.lowercased()
        let response = HTTPURLResponse(
            url: url,
            statusCode: 200,
            httpVersion: "HTTP/1.1",
            headerFields: [
                "Content-Type": mimeTypes[ext] ?? "application/octet-stream",
                "Content-Length": "\(data.count)",
                "Cache-Control": "no-cache"
            ])!
        urlSchemeTask.didReceive(response)
        urlSchemeTask.didReceive(data)
        urlSchemeTask.didFinish()
    }

    func webView(_ webView: WKWebView, stop urlSchemeTask: WKURLSchemeTask) {
        // Réponses synchrones : rien à annuler.
    }
}

final class ViewController: UIViewController, WKNavigationDelegate, WKUIDelegate {
    private var webView: WKWebView!

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white

        let configuration = WKWebViewConfiguration()
        configuration.setURLSchemeHandler(LocalSchemeHandler(), forURLScheme: "pixelmessages")
        // Données persistantes (pseudo, clés, historique en localStorage).
        configuration.websiteDataStore = .default()
        configuration.allowsInlineMediaPlayback = true
        // Appels audio WebRTC (feat:7) : l'audio distant doit
        // pouvoir démarrer sans geste frais (côté appelant, la
        // réponse arrive par polling, hors geste utilisateur).
        // getUserMedia/RTCPeerConnection existent dans WKWebView
        // depuis iOS 14.3 (cible 15.0) ; permission micro via
        // requestMediaCapturePermissionFor ci-dessous + Info.plist.
        configuration.mediaTypesRequiringUserActionForPlayback = []
        configuration.allowsAirPlayForMediaPlayback = true

        // Signale au JS qu'on est dans l'appli native (pas de hint
        // d'installation Safari, pas de service worker).
        let nativeFlag = WKUserScript(
            source: "window.__PIXEL_NATIVE__ = true;",
            injectionTime: .atDocumentStart,
            forMainFrameOnly: true)
        configuration.userContentController.addUserScript(nativeFlag)

        webView = WKWebView(frame: view.bounds, configuration: configuration)
        webView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        webView.navigationDelegate = self
        webView.uiDelegate = self
        webView.scrollView.bounces = false
        webView.allowsBackForwardNavigationGestures = false
        view.addSubview(webView)

        if let url = URL(string: "pixelmessages://localhost/index.html") {
            webView.load(URLRequest(url: url))
        }
    }

    // Liens externes (aucun attendu dans l'appli) : ouverts hors appli,
    // jamais de navigation distante dans la WebView.
    func webView(_ webView: WKWebView,
                 decidePolicyFor navigationAction: WKNavigationAction,
                 decisionHandler: @escaping (WKNavigationActionPolicy) -> Void) {
        guard let url = navigationAction.request.url else {
            decisionHandler(.cancel)
            return
        }
        if url.scheme == "pixelmessages" || url.scheme == "about" {
            decisionHandler(.allow)
        } else {
            if navigationAction.navigationType == .linkActivated {
                UIApplication.shared.open(url)
            }
            decisionHandler(.cancel)
        }
    }

    // Micro (messages vocaux + appels audio WebRTC) : iOS demande l'autorisation système
    // via NSMicrophoneUsageDescription, on accorde côté WebView.
    @available(iOS 15.0, *)
    func webView(_ webView: WKWebView,
                 requestMediaCapturePermissionFor origin: WKSecurityOrigin,
                 initiatedByFrame frame: WKFrameInfo,
                 type: WKMediaCaptureType,
                 decisionHandler: @escaping (WKPermissionDecision) -> Void) {
        decisionHandler(.grant)
    }
}
