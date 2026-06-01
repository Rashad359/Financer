//
//  BaseTextField.swift
//  Financer
//
//  Created by Rashad on 14.05.26.
//

import SwiftUI

struct BaseTextField: View {
    var placeholder: String = "placeholder"
    var keyboardType: UIKeyboardType = .default
    @Binding var text: String
    
    var body: some View {
        TextField(placeholder, text: $text)
            .padding(.vertical, 16)
            .padding(.horizontal, 14)
            .roundedRectBackground(cornerRadius: 16, color: .white, strokeColor: .customGrayBorder, lineWidth: 1)
            .keyboardType(keyboardType)
    }
}

#Preview {
    BaseTextField(placeholder: "Something", text: .constant(""))
}
