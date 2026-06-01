//
//  TabbarView.swift
//  Financer
//
//  Created by Rashad on 19.05.26.
//

import SwiftUI

struct TabbarView: View {
    @State private var selectedTab = 0
    
    var body: some View {
        ZStack(alignment: .bottom) {
            
            //Content
            TabbarContent(selectedTab: selectedTab)
            
            //Custom tab bar
            CustomBar(selectedTab: $selectedTab)
                .padding(.bottom, 20)
        }
    }
}

struct TabbarContent: View {
    let selectedTab: Int
    
    var body: some View {
        Group {
            switch selectedTab {
            case 0:
                HomeView()
            case 1:
                SettingsView()
            default:
                EmptyView()
            }
        }
    }
}

struct CustomBar: View {
    @Namespace private var animation
    @Binding var selectedTab: Int
    
    var mediumImpact = UIImpactFeedbackGenerator(style: .medium)
    
    let tabs = [
        TabItem(icon: "house.fill", title: "Home", effect: .bounce),
        TabItem(icon: "gear", title: "Settings", effect: .rotate)
    ]
    
    var body: some View {
        HStack(spacing: 0) {
            ForEach(tabs.indices, id: \.self) { index in
                Button {
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                        selectedTab = index
                        mediumImpact.impactOccurred()
                    }
                } label: {
                    HStack(spacing: 0) {
                        Image(systemName: tabs[index].icon)
                            .font(.system(size: 22))
                            .foregroundStyle(selectedTab == index ? .white : .gray)
                            .frame(width: 60, height: 50)
                            .tabIconEffect(tabs[index].effect, isActive: selectedTab == index)
                        
                        if selectedTab == index {
                            Text(tabs[index].title)
                                .padding(.trailing, 10)
                                .offset(x: -10)
                                .foregroundStyle(.white)
                        }
                    }
                    .background(
                        Capsule()
                            .fill(selectedTab == index ? .customPurple : .clear)
                            .padding(.vertical, 5)
                    )
                }
            }
        }
        .padding(.horizontal, 8)
        .background(
            Capsule()
                .fill(
                    Color.white
                )
                .shadow(color: .black.opacity(0.2), radius: 15, y: 5)
        )
    }
}

struct TabItem {
    let icon: String
    let title: String
    let effect: TabEffect
}

enum TabEffect {
    case bounce
    case rotate
}

#Preview {
    TabbarView()
}
