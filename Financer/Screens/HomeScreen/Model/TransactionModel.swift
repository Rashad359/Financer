//
//  TransactionsModel.swift
//  Financer
//
//  Created by Rashad on 14.05.26.
//

import SwiftData
import SwiftUI

@Model
class TransactionModel {
    var id: UUID
    var title: String
    var amount: Double
    var type: TransactionType
    
    init(id: UUID, title: String, amount: Double, type: TransactionType) {
        self.id = id
        self.title = title
        self.amount = amount
        self.type = type
    }
}
