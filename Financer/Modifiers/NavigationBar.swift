//
//  navigationBar.swift
//  Financer
//
//  Created by Rashad on 14.05.26.
//

import SwiftUI

struct NavigationBar: ViewModifier {
    var title: String
    
    func body(content: Content) -> some View {
        content
            .navigationBarBackButtonHidden()
            .toolbar {
                toolbar
            }
    }
    
    @ToolbarContentBuilder
    private var toolbar: some ToolbarContent {
        ToolbarItem(placement: .principal) {
            Text(title)
                .foregroundStyle(.customBlack)
                .manrope(.bold, size: 16)
        }
        
        if #available(iOS 26, *) {
            ToolbarItem(placement: .topBarLeading) {
                BackButton()
            }
            .sharedBackgroundVisibility(.hidden)
        } else {
            ToolbarItem(placement: .topBarLeading) {
                BackButton()
            }
        }
    }
}

extension View {
    func navigationBar(title: String = "Title") -> some View {
        modifier(NavigationBar(title: title))
    }
}
