//
//  IconEffects.swift
//  Financer
//
//  Created by Rashad on 19.05.26.
//

import SwiftUI

struct TabIconEffects: ViewModifier {
    let effect: TabEffect
    let isActive: Bool
    
    func body(content: Content) -> some View {
        switch effect {
        case .bounce:
            content
                .symbolEffect(.bounce, options: .repeat(1), isActive: isActive)
        case .rotate:
            content
                .symbolEffect(.rotate, options: .repeat(1), isActive: isActive)
        }
    }
}

extension View {
    func tabIconEffect(_ effect: TabEffect = .bounce, isActive: Bool) -> some View {
        modifier(TabIconEffects(effect: effect, isActive: isActive))
    }
}
