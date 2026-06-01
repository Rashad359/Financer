//
//  RoundedRectangle.swift
//  Financer
//
//  Created by Rashad on 13.05.26.
//

import SwiftUI

struct RoundedRectBackground: ViewModifier {
    var cornerRadius: CGFloat
    var color: Color
    var strokeColor: Color
    var lineWidth: CGFloat
    
    func body(content: Content) -> some View {
        content
            .background(
                RoundedRectangle(cornerRadius: cornerRadius)
                    .fill(color)
                    .stroke(strokeColor, lineWidth: lineWidth)
            )
    }
}

extension View {
    func roundedRectBackground(cornerRadius: CGFloat = 12, color: Color = .black, strokeColor: Color = .gray, lineWidth: CGFloat = 0) -> some View {
        modifier(RoundedRectBackground(cornerRadius: cornerRadius, color: color, strokeColor: strokeColor, lineWidth: lineWidth))
    }
}
