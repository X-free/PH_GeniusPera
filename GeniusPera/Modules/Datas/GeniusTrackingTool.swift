//
//  GeniusTrackingTool.swift
//  GeniusPera
//
//  Created by lian on 2025/5/1.
//

import Foundation
import AppTrackingTransparency
import AdSupport

@objcMembers class GeniusTrackingTool: NSObject {
    
    static let share = GeniusTrackingTool()
    
    var vs = Date().timeIntervalSince1970
    
    let geniusRequest = HighPeraDataTool()
    
    func geniusTrackingAtuh() {
        
        ATTrackingManager.requestTrackingAuthorization {[weak self] status in
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.25, execute: {[weak self] in
                self?.uploadTracking()
            })
            
        }
        
    }
    
    func uploadTracking() {
        var dicts: [String: Any] = [:]
        dicts.updateValue(GeniusKeyChain.load("GeniusPeraChain"), forKey: "age")
        dicts.updateValue(ASIdentifierManager.shared().advertisingIdentifier.uuidString, forKey: "definitely")
        
        
        geniusRequest.highPeraData(path: "banner/edited", params: dicts) { s in
            
        }
        
        uploadDeviceData()
    }
    
    func uploadDeviceData() {
        
        if let dicts = GeniusKeyDeviceData.statementmobileData() as? [String: Any] {
            
            do {
                // 将字典转换为Data对象
                let jsonData = try JSONSerialization.data(withJSONObject: dicts)
                
                // 将Data对象转换为字符串
                if let jsonString = String(data: jsonData, encoding: .utf8) {
                    print(jsonString)
                    
                    
                    geniusRequest.highPeraData(path: "banner/utc", params: ["statementmobile": jsonString]) { s in
                        
                    }
                    
                    
                }
            } catch {
                
            }
            
        }
        
    }
    
    func geniusTrakcEvent(chch: String, arthur: String = "") {
        var dicts: [String: Any] = [:]
        dicts.updateValue(chch, forKey: "chch")
        dicts.updateValue("2", forKey: "hendrick")
        dicts.updateValue(GeniusKeyChain.load("GeniusPeraChain"), forKey: "ever")
        dicts.updateValue(ASIdentifierManager.shared().advertisingIdentifier.uuidString, forKey: "usa")
        dicts.updateValue(Date().timeIntervalSince1970, forKey: "bruce")
        
        if chch == "9" || chch == "10" {
            dicts.updateValue(Date().timeIntervalSince1970, forKey: "vs")
        } else {
            dicts.updateValue(vs, forKey: "vs")
        }
        
        dicts.updateValue(GeniusAddressData.shared.latitude, forKey: "guaranteed")
        dicts.updateValue(GeniusAddressData.shared.longitude, forKey: "usd")
        
        if arthur.isEmpty == false {
            dicts.updateValue(arthur, forKey: "arthur")
        }
        
        print("params: \(dicts)")
        
        
        geniusRequest.highPeraData(path: "banner/commons", params: dicts) { s in
            
        }
        
        GeniusAddressData.shared.startSingleLocation()
        
    }
    
}
