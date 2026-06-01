//
//  CustomFonts.swift
//  Financer
//
//  Created by Rashad on 13.05.26.
//

import Foundation

enum CustomFonts {
    enum Manrope: String {
        case regular
        case extraLight
        case light
        case medium
        case semiBold
        case bold
        case extraBold
        
        var fontName: String {
            switch self {
            case .regular:
                return "Manrope-Regular"
            case .extraLight:
                return "Manrope-ExtraLight"
            case .light:
                return "Manrope-Light"
            case .medium:
                return "Manrope-Medium"
            case .semiBold:
                return "Manrope-SemiBold"
            case .bold:
                return "Manrope-Bold"
            case .extraBold:
                return "Manrope-ExtraBold"
            }
        }
    }
}
