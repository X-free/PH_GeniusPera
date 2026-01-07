//
//  Color+High.swift
//  GeniusPera
//
//  Created by Flyer Free on 2025/6/23.
//

import Foundation
import SwiftUI

extension Color {
    init(_ hex: String) {
        self.init(hex, alpha: 1)
    }
    /// 字符串 16进制转化颜色
    /// - Parameter hex: 例如 "0xffffff" "#ffffff" "ffffff"
    /// - Parameter alpha: 透明度 0~1
    /// - Returns: Color
    init(_ hex: String, alpha: Double = 1.0) {
        var hex = hex
        hex = hex.trimmingCharacters(in: .whitespaces)
        
        if hex.hasPrefix("#") {
            hex = (hex as NSString).replacingOccurrences(of: "#", with: "")
        }else if hex.hasPrefix("0x") {
            hex = (hex as NSString).replacingOccurrences(of: "0x", with: "")
        }
        
        if hex.count != 6 {
            self = Color.clear
        }
        
        var rgbValue: UInt64 = 0
        if Scanner(string: hex).scanHexInt64(&rgbValue) {
            let components = (
                R: Double((rgbValue >> 16) & 0xff) / 255.0,
                G: Double((rgbValue >> 08) & 0xff) / 255.0,
                B: Double((rgbValue >> 00) & 0xff) / 255.0
            )
            self = Color(.sRGB, red: components.R, green: components.G, blue: components.B, opacity: alpha)
        }else {
            self = Color.clear
        }
    }
    
}
