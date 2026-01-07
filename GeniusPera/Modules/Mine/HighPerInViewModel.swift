//
//  HighPerInViewModel.swift
//  GeniusPera
//
//  Created by Flyer Free on 2025/6/23.
//

import Foundation
import Alamofire


@objcMembers class HighPerInViewModel: NSObject {
    
    
    func highCodeGet(phone: String, complete: @escaping (Bool) -> ()) {
        
        guard phone.isEmpty == false else {
            HighToastMsg.toast("Please input your phone number")
            return
        }
        
        HighToastMsg.showHUD()
        
        let urlRequest = HightNetWorkTool.shared.request(url: "banner/add", parameters: ["site": phone])
        
        AF.request(urlRequest)
            .validate()
            .responseData {response in
                
                HighToastMsg.dismissHUD()

                switch response.result {
                case .success(let data):
                    guard let decoded = HightResPonse<HighPerInModel>.deserialize(from: data) else {
                        return
                    }
                    
//                    print("返回结果：\(decoded.toJSONString() ?? "")")

                    HighToastMsg.toast(decoded.powered)
                    
                    guard decoded.codeType == .success else {
                        return
                    }
                    
                    complete(true)
                    
                    
                case .failure(let error):
                    HighToastMsg.dismissHUD()
//                    print("错误结果：\(error)")
                    
                    let statusCode = response.response?.statusCode ?? -1
                    
                    
                }
            }
    }
    
    func highCodeVoz(phone: String, complete: @escaping (Bool) -> ()) {
        
        guard phone.isEmpty == false else {
            HighToastMsg.toast("Please input your phone number")
            return
        }
        
        let urlRequest = HightNetWorkTool.shared.request(url: "banner/languages", parameters: ["site": phone])
        
        HighToastMsg.showHUD()

        AF.request(urlRequest)
            .validate()
            .responseData {response in
                HighToastMsg.dismissHUD()
                
                switch response.result {
                case .success(let data):
                    guard let decoded = HightResPonse<HighPerInModel>.deserialize(from: data) else {
                        return
                    }
                    
//                    print("返回结果：\(decoded.toJSONString() ?? "")")

                    HighToastMsg.toast(decoded.powered)
                    
                    guard decoded.codeType == .success else {
                        return
                    }
                    
                    complete(true)
                    
                case .failure(let error):
                    HighToastMsg.dismissHUD()
//                    print("错误结果：\(error)")
                    
                    let statusCode = response.response?.statusCode ?? -1
                    
                    
                }
            }
    }
    
    func highCodeIn(phone: String, code: String, complete: @escaping (HighPerInModel) -> ()) {
        
        guard phone.isEmpty == false else {
            HighToastMsg.toast("Please input your phone number")
            return
        }
        
        guard code.isEmpty == false else {
            HighToastMsg.toast("please enter verification code")
            return
        }
        
        let urlRequest = HightNetWorkTool.shared.request(url: "banner/mediawiki", parameters: ["terms": phone, "additional": code])
        
        HighToastMsg.showHUD()
        
        AF.request(urlRequest)
            .validate()
            .responseData {response in
                
                HighToastMsg.dismissHUD()
                
                switch response.result {
                case .success(let data):
                    guard let decoded = HightResPonse<HighPerInModel>.deserialize(from: data), decoded.codeType == .success else {
                        return
                    }
                    
                    HighToastMsg.toast(decoded.powered)

                    guard let model = decoded.statementmobile else {
                        return
                    }

//                    print("返回结果：\(decoded.toJSONString() ?? "")")
                    
                    UserDefaults.standard.set(model.offering, forKey: "offering")
                    UserDefaults.standard.synchronize()
                    
                    
                    complete(model)
                    
                case .failure(let error):
                    HighToastMsg.dismissHUD()

//                    print("错误结果：\(error)")
                    
                    let statusCode = response.response?.statusCode ?? -1
                    
                    
                }
            }
    }
    
}
