//
//  SpashView.swift
//  Financer
//
//  Created by Rashad on 19.05.26.
//

import SwiftUI

struct SplashView: View {
    @State private var isActive: Bool = false
    @State private var showText: Bool = false
    
    var body: some View {
        ZStack {
            if self.isActive {
                TabbarView()
            } else {
                ZStack {
                    Color.iconBackground
                        .ignoresSafeArea()
                    
                    VStack {
                        Image("wallet")
                            .resizable()
                            .frame(width: 100, height: 100)
                        
                        if showText {
                            Text("Financer")
                                .manrope(.bold, size: 50)
                                .offset(y: -30)
                        }
                    }
                }
            }
        }
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                withAnimation {
                    self.isActive = true
                }
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                withAnimation(.spring(response: 0.2, dampingFraction: 0.6, blendDuration: 1)) {
                    self.showText = true
                }
            }
        }
    }
}

#Preview {
    SplashView()
}
