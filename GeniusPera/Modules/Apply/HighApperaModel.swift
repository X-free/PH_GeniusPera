//
//  HighApperaModel.swift
//  GeniusPera
//
//  Created by Flyer Free on 2025/7/8.
//

import Foundation

import SmartCodable

@objcMembers class HighApperaModel: NSObject, SmartCodable {
    
    var globalnews: [HighApperaList] = []
    
    var speaks: [HighApperaList] = []
    
    required override init() {
        
    }
    
    
}


@objcMembers class HighApperaList: NSObject, SmartCodable {
    
    var comparative = ""
    var leaving = ""
    var mediawiki = ""
    var option = ""
    var refusing = 0
    var best = ""
    var jen = ""
    var gerson = ""
    var putting = ""
    var butterfield = ""
    var kelsey = ""
    
    var thousands = ""
    var calgaryherald = ""
    var draws = ""

    var cowboy = ""
    var enough = ""
    var steam = ""
    var separatist = ""
    var colonist: [HighApperaOption] = []
    
    var intellectuals: [HighApperaOption] = []
    
    var edited = ""
    
    var relation = ""
    
    func didFinishMapping() {
    
        for obj in intellectuals {
            if obj.calgaryherald == butterfield {
                edited = obj.edited
            }
            
            if thousands == obj.edited {
                butterfield = obj.calgaryherald
            }
        }
        
        if draws.count > 0 && calgaryherald.count > 0 {
            relation = calgaryherald + "|" + draws
        } else if draws.count > 0 {
            relation = draws
        }
        
    }
    
    required override init() {
        
    }
    
    
}





@objcMembers class HighApperaOption: NSObject, SmartCodable {
    
    
    var calgaryherald = ""
    var edited = ""
    
    required override init() {
        
    }
    
}
