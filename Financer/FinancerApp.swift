//
//  FinancerApp.swift
//  Financer
//
//  Created by Rashad on 03.04.26.
//

import SwiftData
import SwiftUI

@main
struct FinancerApp: App {
    var body: some Scene {
        WindowGroup {
            NavigationStack {
//                CustomScrollTest()
                SplashView()
                    .preferredColorScheme(.light)
            }
            .modelContainer(for: TransactionModel.self)
        }
    }
}
