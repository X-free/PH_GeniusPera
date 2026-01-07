//
//  HightNetWorkTool.swift
//  GeniusPera
//
//  Created by Flyer Free on 2025/6/23.
//

import Foundation
import Alamofire
import SmartCodable

enum HTTPMethodType {
    case get, post
}

enum NetworkError: Error {
    case decodeFail
    case serverError(String)
    case unknown
}

typealias ReplaceDemandHandler = ([[String:String]]) -> Void

class HightNetWorkTool {
    
    private var replaceDemandHandler: ReplaceDemandHandler?

    static let shared = HightNetWorkTool()
    
    var baseUrl:String = "http://8.222.219.140/lawyer/"
    
    private init() {}
    
    func request(
        url: String,
        method: HTTPMethodType = .get,
        parameters: [String: Any]? = nil,
        showLoading: Bool = false,
        timeout: TimeInterval = 20
    ) -> URLRequest {
        
        let newUrl = HighRequestPath.highPahtPrams(baseUrl + url)
        
        let httpMethod: HTTPMethod = method == .get ? .get : .post
        let allHeaders = HTTPHeaders.default
        
        var urlRequest = try! URLRequest(url: newUrl, method: httpMethod, headers: allHeaders)
        urlRequest.timeoutInterval = timeout

        urlRequest = try! URLEncoding.default.encode(urlRequest, with: parameters)

        return urlRequest

    }
    
    //获取url
    func getBaseUrlAddUrl(baseUrlAddUrl: String) -> String {
        var baseUrl = baseUrlAddUrl;
//        let wealth = UserInfoManager.shared.userModel?.wealth
//        let earth = UserInfoManager.shared.contentsModel?.earth;
//        var dict = [String : Any]()
//        if baseUrlAddUrl.contains("?") {
//            baseUrl = baseUrl + "&paying=\(NetworkManager.getPaying())"
//            dict = ["driven":NetworkManager.getDriven(),"lands":UserInfoManager.shared.getOrCreateIDFV(),"richest":UIDevice.current.systemVersion,"wealth":wealth ?? "","continuing":UserInfoManager.shared.getContinuing(),"earth":earth ?? "2"]
//        } else {
//            baseUrl = baseUrl + "?" + "paying=\(NetworkManager.getPaying())"
//            dict = ["driven":NetworkManager.getDriven(),"lands":UserInfoManager.shared.getOrCreateIDFV(),"richest":UIDevice.current.systemVersion,"wealth":wealth ?? "","continuing":UserInfoManager.shared.getContinuing(),"earth":earth ?? "2"]
//        }
//        
//        let result = dict.reduce("") { (result, pair) in
//            return result + "&\(pair.key)=\(pair.value)"
//        }
//        
//        return baseUrl + result
        
        return baseUrl
    }
    
    
}


