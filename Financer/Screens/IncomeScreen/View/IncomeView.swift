//
//  ExpenseView.swift
//  Financer
//
//  Created by Rashad on 14.05.26.
//

internal import Combine
import SwiftData
import SwiftUI

struct IncomeView: View {
    @Environment(\.modelContext) var modelContext
    @State private var text: String = ""
    @State private var amount: String = ""
    var transactions: [TransactionModel]
    @Environment(\.dismiss) private var dismiss
    
    @State private var keyboardHeight: CGFloat = 0
    
    var body: some View {
        ZStack {
            Color.customBackground
                .ignoresSafeArea()
            
            VStack(spacing: 60) {
                Spacer()
                
                IndicatorIcon(type: .income)
                
                VStack {
                    BaseTextField(placeholder: "Set name for income", text: $text)
                    
                    BaseTextField(placeholder: "Set amount", keyboardType: .decimalPad, text: $amount)
                }
                
                Spacer()
                Spacer()
                
                BaseButton(title: "Confirm") {
                    guard !text.isEmpty,
                          !amount.isEmpty else { return }
                    
                    let model = TransactionModel(id: UUID(), title: text, amount: Double(amount.replaceComma) ?? 0, type: .income)
                    
                    modelContext.insert(model)
//                    transactions.insert(.init(id: UUID(), title: text, amount: Double(amount.replaceComma) ?? 0, type: .income), at: 0)
                    
                    dismiss()
                }
                .padding(.bottom, 50)
                .offset(y: keyboardHeight != 0 ? -keyboardHeight + 30 : -keyboardHeight)
            }
            .padding(.horizontal, 20)
        }
        .ignoresSafeArea()
        .onReceive(keyboardPublisher) { height in
            keyboardHeight = height
        }
        .animation(.easeInOut(duration: 0.2), value: keyboardHeight)
        .navigationBar(title: "Add Income")
        
    }
    
    var keyboardPublisher: AnyPublisher<CGFloat, Never> {
        Publishers.Merge(
            NotificationCenter.default
                .publisher(for: UIResponder.keyboardWillShowNotification)
                .compactMap { $0.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect }
                .map { $0.height },
            NotificationCenter.default
                .publisher(for: UIResponder.keyboardWillHideNotification)
                .map { _ in CGFloat(0) }
        )
        .eraseToAnyPublisher()
    }
}

#Preview {
    IncomeView(transactions: [.init(id: UUID(), title: "Something", amount: 20, type: .income)])
}
