//
//  HighDetailModel.swift
//  GeniusPera
//
//  Created by Flyer Free on 2025/7/8.
//

import Foundation
import SmartCodable

@objcMembers class HighDetailModel: NSObject, SmartCodable {
    
    var offering = ""
    
    var judi: HighJudiModel?
    
    var makes: [HighMakesModel] = []
    
    var drew: HighDrewModel?
    
    var things: HighThingsModel?
    
    
    
    required override init() {
        
    }
}


@objcMembers class HighJudiModel: NSObject, SmartCodable {
    
    var short = ""
    var shortx = ""
    var yahoo = ""
    var troops = ""
    var statessecessionist = ""
    var annexationsproposed = ""
    var canadaproposed = ""
    var backlash = ""
    var sparks = ""
    var canadapolitical = ""
    var worth = ""
    var offer = ""
    var must = ""
    var canadasecond = ""
    var welcome = ""
    
    var answer: HighAnswerModel?
    
    required override init() {
        
    }
    
    func didFinishMapping() {
        shortx = short
    }
    
}


@objcMembers class HighAnswerModel: NSObject, SmartCodable {
    
    var difficult:HighAnswerItem?
    
    var saving:HighAnswerItem?
    
    required override init() {
        
    }
    
    
}


@objcMembers class HighAnswerItem: NSObject, SmartCodable {
    
    var comparative  = ""
    var surprisingly  = ""
    
    required override init() {
        
    }
    
    
}




@objcMembers class HighMakesModel: NSObject, SmartCodable {
    
    var comparative  = ""
    var leaving  = ""
    var edited  = ""
    var canadasecond  = ""
    var jen  = false
    var gerson  = ""
    var vice  = ""
    var meet  = ""
    var best  = ""
    var mack  = ""
    var lamoureux  = ""
    var edward  = ""
    
    required override init() {
        
    }
    
}

@objcMembers class HighDrewModel: NSObject, SmartCodable {
    
    var vice = ""
    
    required override init() {
        
    }
    
}


@objcMembers class HighThingsModel: NSObject, SmartCodable {
    
    var comparative = ""
    var brown = ""
    
    required override init() {
        
    }
    
}




