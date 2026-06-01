//
//  AllTransactionsView.swift
//  Financer
//
//  Created by Rashad on 14.05.26.
//

import SwiftUI

struct AllTransactionsView: View {
    var transactions: [TransactionModel]
    @State private var showEditSheet: Bool = false
    @State private var selectedIndex: Int = 0
    
    var body: some View {
        ZStack {
            Color.customBackground
                .ignoresSafeArea()
            
            ScrollView {
                VStack {
                    TransactionsComp(breakLimit: true, topTitlePresent: false, transactions: transactions, showEditSheet: $showEditSheet, selectedIndex: $selectedIndex)
                    
                    Spacer()
                }
                .padding(.horizontal, 20)
            }
        }
        .navigationBar(title: "All Transactions")
        .sheet(isPresented: $showEditSheet) {
            EditTransactionView(transaction: transactions[selectedIndex])
        }
    }
}

#Preview {
    AllTransactionsView(transactions: [.init(id: UUID(), title: "Test", amount: 20, type: .income)])
}
