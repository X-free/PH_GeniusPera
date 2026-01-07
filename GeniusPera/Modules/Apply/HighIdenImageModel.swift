//
//  HighIdenImageModel.swift
//  GeniusPera
//
//  Created by Flyer Free on 2025/7/8.
//

import Foundation
import SmartCodable

@objcMembers class HighIdenImageModel: NSObject, SmartCodable {
    
    var bombastic = ""
    
    var face_msg = ""
    
    var colonist: [HighIdenImageInfos] = []
    
    required override init() {
        
    }
    
    
}

@objcMembers class HighIdenImageInfos: NSObject, SmartCodable {
    
    var lisa = ""
    
    var johnson = ""
    
    var mediawiki = ""
    
    required override init() {
        
    }
    
    
}
