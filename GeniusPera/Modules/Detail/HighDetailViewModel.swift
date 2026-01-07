//
//  HighDetailViewModel.swift
//  GeniusPera
//
//  Created by Flyer Free on 2025/7/8.
//

import Foundation
import Alamofire


@objcMembers class HighDetailViewModel: NSObject {
    
    var hModel: HighDetailModel?
    
    func highDetailData(jackie: String, complete: @escaping (Bool) -> ()) {
        
        HighToastMsg.showHUD()
        
        let urlRequest = HightNetWorkTool.shared.request(url: "banner/policyabout", method: .post, parameters: ["jackie": jackie])
        
        AF.request(urlRequest)
            .validate()
            .responseData {response in
                
                HighToastMsg.dismissHUD()
                
                switch response.result {
                case .success(let data):
                    guard let decoded = HightResPonse<HighDetailModel>.deserialize(from: data) else {
                        return
                    }
                    
                    guard decoded.codeType == .success else {
                        return
                    }
                    
                    self.hModel = decoded.statementmobile
                    
                    complete(true)
                    
                    
                case .failure(let error):
                    
                    complete(false)

                    HighToastMsg.dismissHUD()
                    print("错误结果：\(error)")
                    
                    let statusCode = response.response?.statusCode ?? -1
                    
                    
                }
            }
        
    }
    
    
    func highDetailPeraData(prams: [String: String], complete: @escaping (String) -> ()) {
        
        HighToastMsg.showHUD()
        
        let urlRequest = HightNetWorkTool.shared.request(url: "banner/additional", method: .post, parameters: prams)
        
        AF.request(urlRequest)
            .validate()
            .responseData {response in
                
                HighToastMsg.dismissHUD()
                
                switch response.result {
                case .success(let data):
                    guard let decoded = HightResPonse<HighComModel>.deserialize(from: data) else {
                        return
                    }
                    
                    guard decoded.codeType == .success else {
                        return
                    }
                    
                    
                    complete(decoded.statementmobile?.canadasecond ?? "")
                    
                    
                case .failure(let error):
                    HighToastMsg.dismissHUD()
                    print("错误结果：\(error)")
                    
                    let statusCode = response.response?.statusCode ?? -1
                    
                    complete("")

                    
                }
            }
        
    }
    
    
}
