//
//  ContentView.swift
//  Financer
//
//  Created by Rashad on 05.05.26.
//

import SwiftData
import SwiftUI

struct HomeView: View {
    @Environment(\.modelContext) var modelContext
    @State private var showAllTransactions: Bool = false
    @Query(sort: \TransactionModel.amount, order: .reverse) private var transactions: [TransactionModel] = []
    @State private var navigation: Navigation? = nil
    @State private var showEditSheet: Bool = false
    @State private var selectedIndex: Int = 0
    @State private var displayedBalance: Double = 0
    @State private var balanceTimer: Timer? = nil
    
    let impactLight = UIImpactFeedbackGenerator(style: .light)
    
    private var totalBalance: Double {
        var total: Double = 0
        transactions.forEach { total += $0.amount }
        
        return total
    }
    
    var body: some View {
        ZStack {
            Color.customBackground
                .ignoresSafeArea()
            
            ScrollView(.vertical, showsIndicators: false) {
                VStack(spacing: 24) {
                    primaryBanner
                    
                    setFinancialBudgetBanner
                    
                    TransactionsComp(transactions: transactions, showEditSheet: $showEditSheet, selectedIndex: $selectedIndex) {
                        navigation = .allTransactions
                    }
                }
                .padding(.horizontal, 20)
            }
        }
        .ignoresSafeArea()
        .navigationDestination(item: $navigation, destination: { nav in
            switch nav {
            case .expense:
                IncomeView(transactions: transactions)
            case .spending:
                SpendingView(transactions: transactions)
            case .transfer:
                TransferView(transactions: transactions)
            case .finBudget:
                AddBudgetView()
            case .allTransactions:
                AllTransactionsView(transactions: transactions)
            }
        })
        .sheet(isPresented: $showEditSheet) {
            EditTransactionView(transaction: transactions[selectedIndex])
        }
    }
    
    private func animateBalance() {
        balanceTimer?.invalidate() // Cancel any running timer first

        let start = displayedBalance   // Animate FROM current value
        let target = totalBalance      // Animate TO new value
        let duration: Double = 1.2
        let steps = 60
        let interval = duration / Double(steps)

        var current = 0
        balanceTimer = Timer.scheduledTimer(withTimeInterval: interval, repeats: true) { timer in
            current += 1
            if current % 2 == 0 {
                print(current)
                impactLight.impactOccurred()
            }
            let progress = Double(current) / Double(steps)
            let easedProgress = 1 - pow(1 - progress, 3)
            displayedBalance = start + (target - start) * easedProgress

            if current >= steps {
                displayedBalance = target
                timer.invalidate()
            }
        }
    }
}


extension HomeView {
    private var primaryBanner: some View {
        VStack(spacing: 28) {
            VStack(alignment: .leading) {
                Text("Total balance")
                    .manrope(size: 14)
                
                HStack(alignment: .bottom) {
                    Text("\(displayedBalance.clean)")
                        .manrope(.bold, size: 40)
                        .foregroundStyle(.white)
                        .onAppear {
                            displayedBalance = totalBalance
                        }
                        .onChange(of: totalBalance) { oldValue, newValue in
                            animateBalance()
                        }
                    
                    Text("USD")
                        .manrope(size: 16)
                        .padding(.bottom, 6)
                    
                    Spacer()
                }
            }
            .foregroundStyle(.customGray)
            
            HStack(spacing: 8) {
                ActionButton(text: "Income") {
                    navigation = .expense
                }
                ActionButton(image: "minusSign", text: "spending", width: 18) {
                    navigation = .spending
                }
                ActionButton(image: "transfer", text: "transfer") {
                    navigation = .transfer
                }
            }
        }
        .padding(20)
        .roundedRectBackground(cornerRadius: 18, color: .customBlack)
        .shadow(radius: 10)
        .padding(.top, 45)
    }
    
    private var setFinancialBudgetBanner: some View {
        HStack {
            VStack(alignment: .leading, spacing: 14) {
                VStack(alignment: .leading, spacing: 2) {
                    Text("Set a financial budget")
                        .manrope(.semiBold, size: 16)
                        .foregroundStyle(Color.customDarkPurple)
                    
                    Text("Setting a budget helps your track your finance easier with financer")
                        .manrope(.medium, size: 12)
                        .foregroundStyle(Color.customTextPurple)
                }
                
                Button {
                    navigation = .finBudget
                } label: {
                    Capsule()
                        .fill(
                            Color.customPurple.shadow(
                                .inner(color: .white.opacity(0.5), radius: 2, x: 0, y: 1)
                            )
                        )
                        .frame(width: 97, height: 33)
                        .shadow(color: .black.opacity(0.1), radius: 5, x: 0, y: 0)
                        .overlay(alignment: .center) {
                            Text("Set up now")
                                .foregroundStyle(.white)
                                .manrope(.bold, size: 12)
                        }
                }
            }
            
            Spacer()
            
            Image("Finlus")
        }
        .padding(.vertical, 16)
        .padding(.horizontal, 20)
        .roundedRectBackground(cornerRadius: 18, color: .customLightPurple)
    }
}

extension HomeView {
    enum Navigation {
        case expense
        case spending
        case transfer
        case finBudget
        case allTransactions
    }
}

#Preview {
    HomeView()
}
