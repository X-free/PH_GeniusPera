//
//  HighMainModel.swift
//  GeniusPera
//
//  Created by Flyer Free on 2025/6/23.
//

import Foundation
import SmartCodable


struct HighMainModel: SmartCodable {
        
    var utc: [HighUtc] = []
    
    var available: [String] = []
}


struct HighUtc: SmartCodable {
    
    
    var edited = ""
    
    var controversiesseparatism: [HighControversiesseparatism] = []
    
}


struct HighControversiesseparatism: SmartCodable {
    
    var statessecessionist = ""
    var annexationsproposed = ""
    var americanismpolitical = ""
    var tansill = ""
    var canadaproposed = ""
    var canadapolitical = ""
    var macmillan = ""
    var unificationspan = ""
    var irredentism = ""
    var continentalism = ""
    var essays = ""
    var intellectual = ""
    var inner = ""
    var hamilton = ""
    var allan = ""
    var canadasecond = ""
    var statesnational = ""
    var relationsirredentism = ""
    var nevins = ""
    var richard = ""
    var westview = ""
    var germany = ""
    var austria = ""
    var categories = ""
    
}
