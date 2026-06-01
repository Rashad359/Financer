//
//  BackButton.swift
//  Financer
//
//  Created by Rashad on 14.05.26.
//

import SwiftUI

struct BackButton: View {
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        Image("chevronLeft")
            .resizable()
            .frame(width: 20, height: 20)
            .padding(8)
            .roundedRectBackground(cornerRadius: 8, color: .white)
            .onTapGesture {
                dismiss()
            }
    }
}

#Preview {
    BackButton()
}
