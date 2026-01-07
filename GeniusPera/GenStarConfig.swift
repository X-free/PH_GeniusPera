//
//  GenStarConfig.swift
//  GeniusPera
//
//  Created by lian on 2025/4/21.
//

import Foundation
import IQKeyboardManagerSwift
import MJRefresh

@objcMembers class GenStarConfig: NSObject {
    
    static let share = GenStarConfig()
    
    @MainActor func geniusConfig() {
        
        IQKeyboardManager.shared.isEnabled = true
        IQKeyboardManager.shared.resignOnTouchOutside = true
        
        MJRefreshConfig.default.languageCode = "en"

    }
    
}
