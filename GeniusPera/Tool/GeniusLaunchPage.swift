//
//  GeniusLaunchPage.swift
//  GeniusPera
//
//  Created by lian on 2025/4/22.
//

import Foundation
import UIKit
import MBProgressHUD
import Alamofire
import FBSDKCoreKit

@objcMembers class GeniusLaunchPage: UIViewController {
    
    var lancuhBlock: (() -> Void)?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        let guide2 = UIImageView(image: UIImage(named: "genlaunch"))
        guide2.contentMode = .scaleAspectFill
        guide2.frame = CGRect(x: 0, y: 0, width: UIScreen.main.bounds.size.width, height: UIScreen.main.bounds.size.height)
        view.addSubview(guide2)
        
        MBProgressHUD.showAdded(to: view, animated: true)
        
        highLuanchRequest()
    }
    
    func highLuanchRequest() {
        
        var dict: [String: String] = [:]
        dict.updateValue(GeniusKeyDeviceData.getPreferredLanguage(), forKey: "topic")
        dict.updateValue(GeniusKeyDeviceData.isProxy(), forKey: "add")
        dict.updateValue(GeniusKeyDeviceData.isVPNOn(), forKey: "languages")
        
        let urlRequest = HightNetWorkTool.shared.request(url: "banner/topic", parameters: dict)
        
        AF.request(urlRequest)
            .validate()
            .responseData {[weak self] response in
                
                switch response.result {
                case .success(let data):
                    guard let decoded = HightResPonse<HighLauchModel>.deserialize(from: data), decoded.codeType == .success else {
                        self?.highLuanchRequest()
                        return
                    }
                    
                    guard let model = decoded.statementmobile else {
                        self?.highLuanchRequest()
                        return
                    }
                    
                    UserDefaults.standard.set(model.profit, forKey: "profit")
                    
                    
                    UserDefaults.standard.setValue(model.conductdevelopersstatisticscookie, forKey: "conductdevelopersstatisticscookie")
                    UserDefaults.standard.setValue(model.inc, forKey: "inc")
                    UserDefaults.standard.synchronize()
                    
//                    print("返回结果：\(decoded.toJSONString() ?? "")")
                    
                    Settings.shared.appID = model.foundation?.trademark ?? ""
                    Settings.shared.clientToken =  model.foundation?.privacyed ?? ""
                    Settings.shared.displayName =  model.foundation?.registered ?? ""
                    Settings.shared.appURLSchemeSuffix =  model.foundation?.wikimedia ?? ""
                    Settings.shared.isAutoLogAppEventsEnabled = true
                    
                    // 调用 Facebook SDK 的初始化方法
                    ApplicationDelegate.shared.application(UIApplication.shared, didFinishLaunchingWithOptions: nil)
                    
                    self?.lancuhBlock?()
                    
                case .failure(let error):
                    
//                    print("错误结果：\(error)")
                    
                    let statusCode = response.response?.statusCode ?? -1
                    
                    self?.highLuanchRequest()
                    
                }
            }
    }
    
    
    
    
}
