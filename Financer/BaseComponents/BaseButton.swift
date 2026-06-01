//
//  BaseButton.swift
//  Financer
//
//  Created by Rashad on 14.05.26.
//

import SwiftUI

struct BaseButton: View {
    var title: String
    var action: (() -> Void)?
    
    var body: some View {
        Button {
            action?()
        } label: {
            Text(title)
                .manrope(.bold, size: 16)
                .foregroundStyle(.white)
                .frame(height: 54)
                .frame(maxWidth: .infinity)
                .background(
                    Capsule()
                        .fill(
                            Color.customPurple.shadow(.inner(color: .white.opacity(0.5), radius: 2, x: 0, y: 2))
                        )
                )
        }
    }
}

#Preview {
    BaseButton(title: "Get Started")
}
