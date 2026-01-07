//
//  HighMiModel.swift
//  GeniusPera
//
//  Created by Flyer Free on 2025/7/6.
//

import Foundation
import SmartCodable

struct HighMiModel: SmartCodable {
     
    var utc: [HighMiUC] = []
    
    var userInfo: HighUser?
    
}

struct HighMiUC: SmartCodable {
    
    
    var comparative = ""
    var canadasecond = ""
    var attribution = ""
}


struct HighUser: SmartCodable {
    
    var userphone = ""
    
}


