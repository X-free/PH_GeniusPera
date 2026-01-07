//
//  GeniusWebController.swift
//  GeniusPera
//
//  Created by lian on 2025/5/1.
//

import Foundation
import WebKit


class ADScreenTool: NSObject {

    static func ad_width() -> CGFloat{
        return UIScreen.main.bounds.width
    }
    
    static func ad_height() -> CGFloat {
        return UIScreen.main.bounds.height
    }
    
    static func ad_topHeight() -> CGFloat {
        return 44 + ad_statusHeight()
    }
    
    static func ad_statusHeight() -> CGFloat {
        let connectedScenes = UIApplication.shared.connectedScenes.first
        guard let windowScene = connectedScenes as? UIWindowScene else { return 0 }
        guard let statusBarManager = windowScene.statusBarManager else { return 0 }
        return statusBarManager.statusBarFrame.height
    }
    
    static func ad_safeBottom() -> CGFloat {
        let connectedScenes = UIApplication.shared.connectedScenes.first
        guard let windowScene = connectedScenes as? UIWindowScene else { return 0 }
        guard let window = windowScene.windows.first else { return 0 }
        return window.safeAreaInsets.bottom
    }
    
}


@objcMembers class GeniusWebController: BaseViewController {
    
    
    var targetURL: String?
    
    func ad_statusHeight() -> CGFloat {
       let connectedScenes = UIApplication.shared.connectedScenes.first
       guard let windowScene = connectedScenes as? UIWindowScene else { return 0 }
       guard let statusBarManager = windowScene.statusBarManager else { return 0 }
       return statusBarManager.statusBarFrame.height
   }
    
    private lazy var configuration : WKWebViewConfiguration = {
        let config = WKWebViewConfiguration()
        config.defaultWebpagePreferences.allowsContentJavaScript = true
        return config
    }()
    
    private lazy var webView: WKWebView = {
        let view = WKWebView(
            frame:CGRectMake(0, ADScreenTool.ad_topHeight() + 3, ADScreenTool.ad_width(), ADScreenTool.ad_height() - ADScreenTool.ad_topHeight() - ADScreenTool.ad_safeBottom() - 1),
            configuration: configuration
        )
        view.navigationDelegate = self
        view.backgroundColor = .clear
        view.allowsBackForwardNavigationGestures = true
        view.scrollView.decelerationRate = .normal
        return view
    }()
    
    private let progressBar: UIProgressView = {
        let view = UIProgressView(progressViewStyle: .default)
        view.frame = CGRect(x: 0, y: ADScreenTool.ad_topHeight() - 2.0, width: view.bounds.size.width, height: 2.0)
        view.tintColor = .systemBlue
        view.trackTintColor = .clear
        return view
    }()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        
        configureHierarchy()
        setupObservers()
        configureJSOperation()
        loadInitialRequest()
        
        layoutNavigationBar()

    }
    
    override func leftBtnAction() {
        if self.webView.canGoBack {
            self.webView.goBack()
        }else {
            super.leftBtnAction()
        }
    }
    
    deinit {
        webView.removeObserver(self, forKeyPath: "estimatedProgress")
        webView.removeObserver(self, forKeyPath: "title")
    }
}

private extension GeniusWebController {
    private func configureHierarchy() {
        view.addSubview(progressBar)
        view.addSubview(webView)
    }
    
    private func setupObservers() {
        webView.addObserver(self, forKeyPath: "estimatedProgress", options: .new, context: nil)
        webView.addObserver(self, forKeyPath: "title", options: .new, context: nil)
    }
    
    private func configureJSOperation() {
        let _ = GeniusJSOperation.init(vc: self, config: configuration)
    }
}

extension GeniusWebController: WKNavigationDelegate {
    func webView(_ webView: WKWebView,
               decidePolicyFor navigationAction: WKNavigationAction,
               decisionHandler: @escaping (WKNavigationActionPolicy) -> Void) {
        guard navigationAction.request.url != nil else {
            return decisionHandler(.cancel)
        }
        
        if navigationAction.targetFrame == nil {
            webView.load(navigationAction.request)
            decisionHandler(.allow)
            return
        }
        decisionHandler(.allow)
    }
    
    func webView(_ webView: WKWebView, decidePolicyFor navigationResponse: WKNavigationResponse, decisionHandler: @escaping (WKNavigationResponsePolicy) -> Void) {
        decisionHandler(.allow)
    }
}

extension GeniusWebController {
    override func observeValue(forKeyPath keyPath: String?, of object: Any?, change: [NSKeyValueChangeKey: Any]?, context: UnsafeMutableRawPointer?) {
        if keyPath == "estimatedProgress" {
            progressBar.progress = Float(webView.estimatedProgress)
            if progressBar.progress == 1 {
                UIView.animate(withDuration: 0.25, delay: 0.3, options: .curveEaseInOut, animations: {
                    self.progressBar.transform = CGAffineTransform(scaleX: 1.0, y: 1.4)
                }) { finished in
                    self.webView.frame.origin.y = ADScreenTool.ad_topHeight()
                    self.progressBar.isHidden = true
                }
            }
        } else if keyPath == "title" {
            if let title = webView.title {
                if title.count > 22 {
                    let truncatedTitle = String(title.prefix(22)) + "..."
                    self.titleLabel.text = truncatedTitle
                } else {
                    self.titleLabel.text = title
                }
            }
        } else {
            super.observeValue(forKeyPath: keyPath, of: object, change: change, context: context)
        }
    }
}

private extension GeniusWebController {
    func loadInitialRequest() {
        guard let url = targetURL else { return }
        
        let turl = GeniusWebUrlTool.geniusWebUrl(url)
        
        if let uri = URL(string: turl) {
            webView.load(URLRequest(url: uri))
            
        }
        
        
    }
}
