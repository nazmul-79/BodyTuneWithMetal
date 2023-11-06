//
//  UIColor+Ext.swift
//  SoothingColors
//
//  Created by BCL Device 8 on 29/8/23.
//

import Foundation
import UIKit

extension UIColor {
    convenience init?(hexString: String) {
        var cleanedHex = hexString.trimmingCharacters(in: .whitespacesAndNewlines)
        cleanedHex = cleanedHex.replacingOccurrences(of: "#", with: "")
        
        var rgbValue: UInt64 = 0
        
        guard Scanner(string: cleanedHex).scanHexInt64(&rgbValue) else {
            return nil
        }
        
        let red = CGFloat((rgbValue & 0xFF0000) >> 16) / 255.0
        let green = CGFloat((rgbValue & 0x00FF00) >> 8) / 255.0
        let blue = CGFloat(rgbValue & 0x0000FF) / 255.0
        
        self.init(red: red, green: green, blue: blue, alpha: 1.0)
    }
    
    func toHex() -> String {
        if let components = self.cgColor.components {
            if components.count >= 3{
                let red = Float(components[0])
                let green = Float(components[1])
                let blue = Float(components[2])
                
                let redInt = Int(red * 255.0)
                let greenInt = Int(green * 255.0)
                let blueInt = Int(blue * 255.0)
                
                return String(format: "#%02X%02X%02X", redInt, greenInt, blueInt)
            }
        }
        return "#ABCDEF"
    }
}
