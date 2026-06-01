//
//  moneyAction.swift
//  Financer
//
//  Created by Rashad on 13.05.26.
//

import SwiftUI

struct ActionButton: View {
    var image: String = "customPlus"
    var text: String = "Text"
    var width: CGFloat = 24
    var height: CGFloat = 24
    var action: (() -> Void)?
    
    var body: some View {
        Button {
            action?()
        } label: {
            VStack(alignment: .center, spacing: 10) {
                Image(image)
                    .renderingMode(.template)
                    .resizable()
                    .frame(width: width, height: height)
                
                Text(text)
                    .manrope(.semiBold, size: 13)
            }
            .foregroundStyle(.white)
            .padding(20)
            .roundedRectBackground(cornerRadius: 12, color: .primaryBackground, strokeColor: .primaryBackground, lineWidth: 1)
        }
    }
}

#Preview {
    ActionButton(image: "someImage", text: "text")
}
