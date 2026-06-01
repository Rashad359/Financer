//
//  Transactions.swift
//  Financer
//
//  Created by Rashad on 13.05.26.
//

import SwiftData
import SwiftUI


struct TransactionsComp: View {
    @Environment(\.modelContext) var modelContext
    @State private var offsets: [Int: CGFloat] = [:]
    @State private var startOffset: CGFloat = 0
    @State private var isDragging: Bool = false
    
    var breakLimit: Bool = false
    var isLimit: Bool {
        return transactions.count < 7 || breakLimit ? false : true
    }
    var limit: Int = 7
    var topTitlePresent: Bool = true
    var transactions: [TransactionModel]
    @Binding var showEditSheet: Bool
    @Binding var selectedIndex: Int
    var topTitleAction: (() -> ())?
    
    func dragGesture(for index: Int) -> some Gesture {
        DragGesture(minimumDistance: 20, coordinateSpace: .local)
            .onChanged { value in
                if !isDragging {
                    startOffset = offsets[index, default: 0]
                    isDragging = true
                }
                
                offsets[index] = min(0, startOffset + value.translation.width)
            }
            .onEnded { value in
                isDragging = false
                
                withAnimation {
                    if value.predictedEndTranslation.width < -30 {
                        offsets[index] = -60
                    } else {
                        offsets[index] = 0
                    }
                }
            }
        
    }
    
    var body: some View {
        VStack(spacing: 0) {
            if topTitlePresent {
                topTitle
                    .padding(.bottom, 16)
            }
            
            if transactions.isEmpty {
                VStack(spacing: 10) {
                    Spacer()
                        .frame(minHeight: 30)
                    
                    Image(systemName: "list.bullet")
                        .resizable()
                        .frame(width: 100, height: 100)
                    
                    Text("Let's add a new transaction!")
                        .manrope(.semiBold, size: 20)
                }
                .foregroundStyle(.gray)
            } else {
                VStack {
                    if isLimit {
                        ForEach(0..<limit, id: \.self) { index in
                            VStack(alignment: .center, spacing: 20) {
                                HStack(spacing: 12) {
                                    IndicatorIcon(type: transactions[index].type)
                                    
                                    Text(transactions[index].title)
                                        .manrope(.semiBold, size: 13)
                                    
                                    Spacer()
                                    
                                    Text(transactions[index].amount < 0 ? "$\(transactions[index].amount.clean)" : "$\(transactions[index].amount.clean)")
                                        .foregroundStyle(transactions[index].amount < 0 ? .customTextGray : .green)
                                }
                                .padding(.top, 20)
                                .padding(.horizontal, 20)
                                
                                Divider()
                                    .padding(.horizontal, 10)
                                    .opacity(index < (limit - 1) ? 1 : 0)
                            }
                            .contentShape(Rectangle())
//                            .onTapGesture {
//                                showEditSheet = true
//                                selectedIndex = index
//                            }
                            .offset(x: offsets[index, default: 0])
                            .gesture(
                                dragGesture(for: index)
                                    .simultaneously(with: TapGesture().onEnded {
                                        if offsets[index, default: 0] == 0 {
                                            showEditSheet = true
                                            selectedIndex = index
                                        }
                                    })
                            )
                            .overlay(alignment: .trailing) {
                                TestItem()
                                    .opacity(-offsets[index, default: 0] / 60)
                                    .padding(.top, 10)
                                    .padding(.bottom, 10)
                                    .padding(.trailing, 30)
                                    .frame(width: max(-offsets[index, default: 0], 0))
                                    .onTapGesture {
                                        withAnimation {
                                            modelContext.delete(transactions[index])
//                                            transactions.remove(at: index)
                                            offsets[index, default: 0] = 0
                                        }
                                    }
                            }
                        }
                    }
                    
                    else {
                        ForEach(0..<transactions.count, id: \.self) { index in
                            VStack(alignment: .center, spacing: 20) {
                                HStack(spacing: 12) {
                                    IndicatorIcon(type: transactions[index].type)
                                    
                                    Text(transactions[index].title)
                                        .manrope(.semiBold, size: 13)
                                    
                                    Spacer()
                                    
                                    Text(transactions[index].amount < 0 ? "$\(transactions[index].amount.clean)" : "$\(transactions[index].amount.clean)")
                                        .foregroundStyle(transactions[index].amount < 0 ? .customTextGray : .green)
                                }
                                .padding(.top, 20)
                                .padding(.horizontal, 20)
                                
                                Divider()
                                    .padding(.horizontal, 10)
                                    .opacity(index < (transactions.count - 1) ? 1 : 0)
                            }
                            .contentShape(Rectangle())
                            //.onTapGesture {
                            //    showEditSheet = true
                            //    selectedIndex = index
                            //}
                            .offset(x: offsets[index, default: 0])
                            .gesture(
                                dragGesture(for: index)
                                    .simultaneously(with: TapGesture().onEnded {
                                        if offsets[index, default: 0] == 0 {
                                            showEditSheet = true
                                            selectedIndex = index
                                        }
                                    })
                            )
                            .overlay(alignment: .trailing) {
                                TestItem()
                                    .opacity(-offsets[index, default: 0] / 60)
                                    .padding(.top, 10)
                                    .padding(.bottom, 10)
                                    .padding(.trailing, 30)
                                    .frame(width: max(-offsets[index, default: 0], 0))
                                    .onTapGesture {
                                        withAnimation {
                                            modelContext.delete(transactions[index])
//                                            transactions.remove(at: index)
                                            offsets[index, default: 0] = 0
                                        }
                                    }
                            }
                        }
                    }
                }
                .clipped()
                .roundedRectBackground(cornerRadius: 18, color: .white)
            }
        }
    }
}

extension TransactionsComp {
    private var topTitle: some View {
        HStack {
            Text("Transactions")
                .manrope(.bold, size: 16)
            
            Spacer()
            
            Button {
                topTitleAction?()
            } label: {
                HStack(spacing: 4) {
                    Text("view all")
                        .manrope(.bold, size: 14)
                    
                    Image("arrowRight")
                }
            }
            .foregroundStyle(.customPurple)
        }
    }
}

//#Preview {
//    TransactionsComp(transactions: .constant([.init(id: UUID(), title: "test", amount: 20, type: .income)]), showEditSheet: .constant(false), selectedIndex: .constant(0))
//}
