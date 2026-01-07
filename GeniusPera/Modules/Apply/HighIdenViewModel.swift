//
//  HighIdenViewModel.swift
//  GeniusPera
//
//  Created by Flyer Free on 2025/7/8.
//

import Foundation
import Alamofire
import SmartCodable

@objcMembers class HighIdenModel: NSObject, SmartCodable {
    
    var edmontonjournal: HighIdenItem?
    
    var encourage: HighIdenItem?
    
    var booze = 0
    
    var buying: [String] = []
    
    var row: [String] = []
    
    var id_front_msg = ""
    
    var face_msg = ""
    
    required override init() {
        
    }
}


@objcMembers class HighIdenItem: NSObject, SmartCodable {
    
    var jen = false
    
    var pronged = ""

    var canadasecond = ""

    
    required override init() {
        
    }
}


@objcMembers class HighIdenViewModel: NSObject {
    
    var hModel: HighIdenModel?
    
    var iModel: HighIdenImageModel?
    
    func highDetailData(jackie: String, complete: @escaping (Bool) -> ()) {
        
        HighToastMsg.showHUD()
        
        let urlRequest = HightNetWorkTool.shared.request(url: "banner/profit", method: .post, parameters: ["jackie": jackie])
        
        AF.request(urlRequest)
            .validate()
            .responseData {response in
                
                HighToastMsg.dismissHUD()
                
                switch response.result {
                case .success(let data):
                    guard let decoded = HightResPonse<HighIdenModel>.deserialize(from: data) else {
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
//                    print("错误结果：\(error)")
                    
                    let statusCode = response.response?.statusCode ?? -1
                    
                    
                }
            }
        
    }
    
    
    func highUploadPeraData(imageData: Data, prams: [String: String], complete: @escaping (Bool) -> ()) {
        
        

        let rootPath = NSSearchPathForDirectoriesInDomains(.documentDirectory, .userDomainMask, true).first

        
        let timeInterval = TimeInterval(Date().timeIntervalSinceNow)
        let date = Date(timeIntervalSince1970: timeInterval)
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyyMMddHHmmss"
        
        let timeDate = formatter.string(from: date)
        guard let path = rootPath else { return }
        let filePath = path + "/\(timeDate).jpg"

        
        let urlRequest = HightNetWorkTool.shared.request(url: "banner/inc", method: .post, parameters: prams)
        
        HighToastMsg.showHUD()

        AF.upload(multipartFormData: { multiPart in
            for (key, value) in prams {
                
                multiPart.append(value.data(using: .utf8)!, withName: key )
            }
            
            multiPart.append(imageData, withName: "annexationLakes", fileName: filePath, mimeType: "image/*")
            
        }, with: urlRequest)
        .uploadProgress(queue: .global(), closure: { progress in
            
        }).responseData(completionHandler: { response in
            
            HighToastMsg.dismissHUD()
            
            switch response.result {
            case .success(let data):
                
//                if let jsonString = String(data: response.data ?? Data(), encoding: .utf8) {
//                    print(jsonString)
//                }

                guard let decoded = HightResPonse<HighIdenImageModel>.deserialize(from: data) else {
                  
                    return
                }
                
                guard decoded.codeType == .success else {
                    HighToastMsg.toast(decoded.powered)

                    return
                }
                
                self.iModel = decoded.statementmobile
                
                complete(true)
                
                
            case .failure(let error):
                
                complete(false)

                HighToastMsg.dismissHUD()
                print("错误结果：\(error)")
                
            }
            
        })
    }
    
    
}
