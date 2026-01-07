//
//  HightResPonse.swift
//  GeniusPera
//
//  Created by Flyer Free on 2025/6/23.
//

import Foundation
import SmartCodable

struct HightResPonse<T:SmartCodable>: SmartCodable{
    
    var mediawiki:Int = 0
    
    var powered:String = ""
    
    var statementmobile:T?
    
    //是否成功
    var codeType:SuccessType{
        
        switch mediawiki {
        case 0:
            return.success
        default:
            return .fail
        }
    }
    
    enum SuccessType {
        case success
        case fail
    }
    
}
