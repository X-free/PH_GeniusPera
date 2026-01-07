//
//  GeniusAddrTool.swift
//  GeniusPera
//
//  Created by lian on 2025/4/29.
//

import Foundation
import SmartCodable
import Alamofire

@objcMembers class HighAddrModel: NSObject, SmartCodable {
    
    var utc: [HighAddrModel] = []

    var calgaryherald = ""
    
    required override init() {
        
    }
    
}


@objcMembers class GeniusAddrTool: NSObject {
    
    static let share = GeniusAddrTool()
    
    @objc var list: [HighAddrModel] = []
    
    func getHighList() {
        
        let urlRequest = HightNetWorkTool.shared.request(url: "banner/creative", method: .get)
        
        AF.request(urlRequest)
            .validate()
            .responseData {response in
                
                
                if let jsonString = String(data: response.data ?? Data(), encoding: .utf8) {
                    print(jsonString)
                }
                
                switch response.result {
                case .success(let data):
                   
                    guard let decoded = HightResPonse<HighAddrModel>.deserialize(from: data) else {
                        return
                    }
                    
                    guard decoded.codeType == .success else {
                      
                        return
                    }
                    
                    self.list = decoded.statementmobile?.utc ?? []
                    
                    
                case .failure(let error):
                    
                    let statusCode = response.response?.statusCode ?? -1

                        
                }
            }
    }
    
    
}
