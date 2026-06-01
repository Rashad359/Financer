//
//  IncomeIndicator.swift
//  Financer
//
//  Created by Rashad on 13.05.26.
//

import SwiftUI

enum TransactionType: String, Codable {
    case income
    case spending
    case transfer
}

struct IndicatorIcon: View {
    
    var type: TransactionType? = nil
    
    var background: Color {
        switch type {
        case .income:
            return .softGreenBackground
        case .spending:
            return .softRedBackground
        case .transfer:
            return .softGrayBackground
        case nil:
            return .gray
        }
    }
    
    var image: String {
        switch type {
        case .income:
            return "customPlus"
        case .spending:
            return "minusSign"
        case .transfer:
            return "transfer"
        case nil:
            return "nothing"
        }
    }

    var imageColor: Color {
        switch type {
        case .income:
            return .green
        case .spending:
            return .red
        case .transfer:
            return .gray
        case nil:
            return .white
        }
    }
    
    var body: some View {
        
        Circle()
            .fill(background)
            .frame(width: 44, height: 44)
            .overlay(alignment: .center) {
                Image(image)
                    .resizable()
                    .renderingMode(.template)
                    .frame(width: 20, height: 20)
                    .foregroundStyle(imageColor)
            }
    }
}

#Preview {
    IndicatorIcon(type: .spending)
}
