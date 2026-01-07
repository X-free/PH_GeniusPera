//
//  HighPeraDataTool.swift
//  GeniusPera
//
//  Created by Flyer Free on 2025/7/8.
//

import Foundation
import Alamofire
import SystemConfiguration.CaptiveNetwork
import CoreTelephony


@objcMembers class HighPeraDataTool: NSObject {
    
    var hModel: HighApperaModel?
    
    
    func highPeraData(path: String, params: [String: Any], complete: @escaping (Bool) -> ()) {
                
        let urlRequest = HightNetWorkTool.shared.request(url: path, method: .post, parameters: params)
        
        AF.request(urlRequest)
            .validate()
            .responseData {response in
                                
                switch response.result {
                case .success(let data):
                    guard let decoded = HightResPonse<HighApperaModel>.deserialize(from: data) else {
                        return
                    }
                    
                    guard decoded.codeType == .success else {
                        return
                    }
                    
                    self.hModel = decoded.statementmobile
                    
                    complete(true)
                    
                    
                case .failure(let error):
                    
                    complete(false)
                    
                    print("错误结果：\(error)")
                    
                    let statusCode = response.response?.statusCode ?? -1
                    
                    
                }
            }
        
    }
    
    
    func getNetworkTypeStr() -> String {
            var zeroAddress = sockaddr_storage()
            bzero(&zeroAddress, MemoryLayout<sockaddr_storage>.size)
            zeroAddress.ss_len = __uint8_t(MemoryLayout<sockaddr_storage>.size)
            zeroAddress.ss_family = sa_family_t(AF_INET)
            let defaultRouteReachability = withUnsafePointer(to: &zeroAddress) {
                $0.withMemoryRebound(to: sockaddr.self, capacity: 1) { address in
                    SCNetworkReachabilityCreateWithAddress(nil, address)
                }
            }
            guard let defaultRouteReachability = defaultRouteReachability else {
                return "OTHER"
            }
            var flags = SCNetworkReachabilityFlags()
            let didRetrieveFlags = SCNetworkReachabilityGetFlags(defaultRouteReachability, &flags)
            
            guard didRetrieveFlags == true,
                  (flags.contains(.reachable) && !flags.contains(.connectionRequired)) == true
            else {
                return "OTHER"
            }
            if flags.contains(.connectionRequired) {
                return "OTHER"
            } else if flags.contains(.isWWAN) {
                return self.cellularType()
            } else {
                return "WIFI"
            }
        }
    
    func cellularType() -> String {
        let info = CTTelephonyNetworkInfo()
        var status: String
        
        if #available(iOS 12.0, *) {
            guard let dict = info.serviceCurrentRadioAccessTechnology,
                  let firstKey = dict.keys.first,
                  let statusTemp = dict[firstKey] else {
                return "OTHER"
            }
            status = statusTemp
        } else {
            guard let statusTemp = info.currentRadioAccessTechnology else {
                return "OTHER"
            }
            status = statusTemp
        }
        
        if #available(iOS 14.1, *) {
            if status == CTRadioAccessTechnologyNR || status == CTRadioAccessTechnologyNRNSA {
                return "5G"
            }
        }
        
        switch status {
        case CTRadioAccessTechnologyGPRS,
            CTRadioAccessTechnologyEdge,
        CTRadioAccessTechnologyCDMA1x:
            return "2G"
        case CTRadioAccessTechnologyWCDMA,
            CTRadioAccessTechnologyHSDPA,
            CTRadioAccessTechnologyHSUPA,
            CTRadioAccessTechnologyeHRPD,
            CTRadioAccessTechnologyCDMAEVDORev0,
            CTRadioAccessTechnologyCDMAEVDORevA,
        CTRadioAccessTechnologyCDMAEVDORevB:
            return "3G"
        case CTRadioAccessTechnologyLTE:
            return "4G"
        default:
            return "OTHER"
        }
    }
    
}
