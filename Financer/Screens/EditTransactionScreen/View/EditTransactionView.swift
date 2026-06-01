//
//  EditTransactionView.swift
//  Financer
//
//  Created by Rashad on 22.05.26.
//

import SwiftUI

struct EditTransactionView: View {
    var transaction: TransactionModel
    @State private var newTitle: String = ""
    @State private var newIncome: String = ""
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        ZStack {
            Color.customBackground
                .ignoresSafeArea()
            
            VStack {
                topBar
                
                Spacer()
                    .frame(maxHeight: 100)
                
                VStack(spacing: 50) {
                    IndicatorIcon(type: transaction.type)
                    
                    VStack {
                        BaseTextField(placeholder: "new title", text: $newTitle)
                        
                        BaseTextField(placeholder: "new income", keyboardType: .decimalPad, text: $newIncome)
                    }
                    .padding(.horizontal, 20)
                }
                
                Spacer()
                
                BaseButton(title: "Save") {
                    //save action
                    let finalValue = Double(newIncome.replaceComma) ?? 0.0
                    
                    transaction.title = newTitle
                    
                    switch transaction.type {
                    case .income:
                        transaction.amount = finalValue > 0 ? finalValue : -finalValue
                    default:
                        transaction.amount = finalValue > 0 ? -finalValue : finalValue
                    }
                    
                    dismiss()
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 10)
            }
            .padding(.top, 30)
            .onAppear {
                newTitle = transaction.title
                newIncome = String(transaction.amount.clean)
            }
        }
    }
}

extension EditTransactionView {
    private var topBar: some View {
        Text("Edit Transaction")
            .manrope(.bold, size: 20)
            .frame(maxWidth: .infinity, alignment: .center)
            .overlay(alignment: .bottomLeading) {
                BackButton()
                    .padding(.bottom, -5)
                    .padding(.leading, 20)
            }
    }
}

#Preview {
    EditTransactionView(transaction: .init(id: UUID(), title: "test", amount: 20, type: .income))
}
