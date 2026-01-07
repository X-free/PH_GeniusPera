//
//  GeniusJSOperation.swift
//  GeniusPera
//
//  Created by lian on 2025/5/1.
//  YN_AsistenDana

import Foundation
import WebKit
import StoreKit

class GeniusJSOperation: NSObject {
    
    weak var controller : GeniusWebController!
    
    weak var config : WKWebViewConfiguration!
    
    init(vc: GeniusWebController, config: WKWebViewConfiguration) {
        super.init()
        
        self.controller = vc
        self.config = config
        
        GeniusTrackingTool.share.vs = Date().timeIntervalSince1970
        
        initObserver()
    }
}

extension GeniusJSOperation {
    
    private func initObserver() {
        let userController = config.userContentController
        userController.add(self, name: "AndQuebec")
        userController.add(self, name: "ImperialAs")
        userController.add(self, name: "StatesSupport")
        userController.add(self, name: "StatesUnited")
        userController.add(self, name: "FreeDamages")
        userController.add(self, name: "LiberalRule")
        userController.add(self, name: "ConcentratedTrump")
        userController.add(self, name: "SearchWas")
        userController.add(self, name: "CornUnited")
        userController.add(self, name: "InMovement")
    }
    
    //    AndQuebec(String url)页面跳转
    //    ImperialAs()关闭当前webview
    //    StatesSupport(String url, String params)带参数页面跳转
    //    StatesUnited()回到首页，并关闭当前页
    //    ColoniesUnited()回到个人中心，并关闭当前页
    //    FreeDamages()跳转到登录页，并清空页面栈
    //    LiberalRule(String phone)拨打电话号码（客户端补充"tel:"）
    //    ConcentratedTrump() app store评分功能
    //    SearchWas() 确认申请埋点调用方法
    //    CornUnited() 开始绑卡时间
    //    InMovement() 结束绑卡时间
    //
}

extension GeniusJSOperation : WKScriptMessageHandler {
    func userContentController(_ userContentController: WKUserContentController, didReceive message: WKScriptMessage) {
        
        switch message.name {
            
        case "AndQuebec":
            jumpControllerWithParams(params:message.body)
            break
        case "ImperialAs":
            closeCurrentPage()
            break
        case "StatesSupport":
            jumpControllerWithParams(params:message.body)
            break
        case "StatesUnited":
            backToHome()
            break
        case "ColoniesUnited":
            backToMine()
            break
        case "FreeDamages":
            gotoLoginPage()
            break
        case "LiberalRule":
            if let arr = message.body as? [String] {
                liberalRule(array: arr)
            }
            break
        case "ConcentratedTrump":
            jumpAppleStore()
            break
        case "SearchWas":
            applyMobStaties(params: message.body)
            break
        case "CornUnited":
            //           GeniusTrackingTool.share.geniusTrakcEvent(chch: "8")
            GeniusTrackingTool.share.vs = Date().timeIntervalSince1970
            
            break
        case "InMovement":
            GeniusTrackingTool.share.geniusTrakcEvent(chch: "8")
            GeniusTrackingTool.share.vs = Date().timeIntervalSince1970
            
            break
        default:
            break
        }
    }
}

extension GeniusJSOperation {
    
    private func closeCurrentPage() {
        topMostViewController().navigationController?.popViewController(animated: true)
    }
    
    private func backToHome() {
        closeCurrentPage()
        topMostViewController().navigationController?.popViewController(animated: true)
        topMostViewController().tabBarController?.selectedIndex = 0
    }
    
    private func backToMine() {
        closeCurrentPage()
        topMostViewController().navigationController?.popViewController(animated: true)
        topMostViewController().tabBarController?.selectedIndex = 2
    }
    
    private func gotoLoginPage() {
        topMostViewController().navigationController?.pushViewController(GeniusLoginViewController(), animated: true)
    }
    
    private func jumpControllerWithParams(params : Any) {
        if let datas = params as? [Any] {
            if let url = datas.first as? String {
                
                if url == "gen://ius.pe.ra/destroyed" {
                    topMostViewController().navigationController?.pushViewController(HighSetController(), animated: true)
                } else if url.hasPrefix("http") {
                    
                    let web = GeniusWebController()
                    web.targetURL = url
                    topMostViewController().navigationController?.pushViewController(web, animated: true)
                } else if url.hasPrefix("gen://ius.pe.ra/andthe") {
                    guard let url = URL(string: url) else {
                        return
                    }
                    
                    var params = [String: String]()
                    let urlComponents = URLComponents(url: url, resolvingAgainstBaseURL: false)
                    if let queryItems = urlComponents?.queryItems {
                        for queryItem in queryItems {
                            params[queryItem.name] = queryItem.value
                        }
                    }
                    
                    if let jackie = params["jackie"],
                       jackie.isEmpty == false {
                        let page = GeniusDetailViewController()
                        page.jackie = jackie
                        topMostViewController().navigationController?.pushViewController(page, animated: true)
                    }
                    
                    
                }
                
            }
        }
    }
    
    private func liberalRule(array: [String]) {
        if let phone = array.first, let url = URL(string: "tel://\(phone)"), UIApplication.shared.canOpenURL(url) {
            UIApplication.shared.open(url, options: [:], completionHandler: nil)
        }
    }
    
    private func jumpAppleStore() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.75, execute: {[weak self] in

            SKStoreReviewController.requestReview()
            
        })
    }
    
    private func applyMobStaties(params : Any) {
        
        guard let datas = params as? [String] else {return}
        GeniusTrackingTool.share.geniusTrakcEvent(chch: "10", arthur: datas.first ?? "")
    }
}
