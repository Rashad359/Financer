//
//  Manrope.swift
//  Financer
//
//  Created by Rashad on 13.05.26.
//

import SwiftUI

struct Manrope: ViewModifier {
    var font: CustomFonts.Manrope
    var size: CGFloat
    
    func body(content: Content) -> some View {
        content
            .font(.custom(font.fontName, size: size))
    }
}

extension View {
    func manrope(_ font: CustomFonts.Manrope = .regular, size: CGFloat = 20) -> some View {
        modifier(Manrope(font: font, size: size))
    }
}
