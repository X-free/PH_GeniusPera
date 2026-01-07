//
//  HighApperaViewModel.swift
//  GeniusPera
//
//  Created by Flyer Free on 2025/7/8.
//

import Foundation
import Alamofire

@objcMembers class HighApperaViewModel: NSObject {
    
    var hModel: HighApperaModel?
    
    
    func highPeraData(path: String, params: [String: String], complete: @escaping (Bool) -> ()) {
        
        HighToastMsg.showHUD()
        
        let urlRequest = HightNetWorkTool.shared.request(url: path, method: .post, parameters: params)
        
        AF.request(urlRequest)
            .validate()
            .responseData {response in
                
                HighToastMsg.dismissHUD()
                
                switch response.result {
                case .success(let data):
                    guard let decoded = HightResPonse<HighApperaModel>.deserialize(from: data) else {
                        return
                    }
                    
                    guard decoded.codeType == .success else {
                        return
                    }
                    
                    print("返回结果：\(decoded.toJSONString() ?? "")")
                    
                    
                    self.hModel = decoded.statementmobile
                    
                    complete(true)
                    
                    
                case .failure(let error):
                    
                    complete(false)
                    
                    HighToastMsg.dismissHUD()
//                    print("错误结果：\(error)")
                    
                    let statusCode = response.response?.statusCode ?? -1
                    
                    
                }
            }
        
    }
    
    
}
