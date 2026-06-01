//import SwiftUI
//
//struct TabbarTest: View {
//    @State private var selectedTab = 0
// 
//    var body: some View {
//        ZStack(alignment: .bottom) {
//            // Content
//            TabContent(selectedTab: selectedTab)
// 
//            // Custom Tab Bar
//            FloatingTabBar(selectedTab: $selectedTab)
//                .padding(.bottom, 20)
//        }
//    }
//}
// 
//struct TabContent: View {
//    let selectedTab: Int
// 
//    var body: some View {
//        Group {
//            switch selectedTab {
//            case 0:
//                Color.blue.opacity(0.1)
//                    .overlay(Text("Home"))
//            case 1:
//                Color.green.opacity(0.1)
//                    .overlay(Text("Search"))
//            case 2:
//                Color.orange.opacity(0.1)
//                    .overlay(Text("Favorites"))
//            case 3:
//                Color.purple.opacity(0.1)
//                    .overlay(Text("Profile"))
//            default:
//                EmptyView()
//            }
//        }
//        .ignoresSafeArea()
//    }
//}
// 
//struct FloatingTabBar: View {
//    @Binding var selectedTab: Int
// 
//    let tabs = [
//        TabItem(icon: "house.fill", title: "Home"),
//        TabItem(icon: "magnifyingglass", title: "Search"),
//        TabItem(icon: "heart.fill", title: "Favorites"),
//        TabItem(icon: "person.fill", title: "Profile")
//    ]
// 
//    var body: some View {
//        HStack(spacing: 0) {
//            ForEach(tabs.indices, id: \.self) { index in
//                Button {
//                    withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
//                        selectedTab = index
//                    }
//                } label: {
//                    HStack(spacing: 0) {
//                        Image(systemName: tabs[index].icon)
//                            .font(.system(size: 22))
//                            .foregroundColor(selectedTab == index ? .white : .gray)
//                            .frame(width: 60, height: 50)
////                            .background(
////                                Circle()
////                                    .fill(selectedTab == index ? Color.blue : Color.clear)
////                                    .padding(.vertical, 5)
////                            )
//                        
//                        if selectedTab == index {
//                            Text("This")
//                                .padding(.trailing, 10)
//                                .offset(x: -10)
//                                .foregroundStyle(.white)
//                        }
//                    }
//                    .background(
//                        Capsule()
//                            .fill(selectedTab == index ? .red : .clear)
//                            .padding(.vertical, 5)
////                            .padding(.horizontal, 5)
//                    )
//                }
//            }
//        }
//        .padding(.horizontal, 8)
//        .background(
//            Capsule()
//                .fill(Color.white)
//                .shadow(color: .black.opacity(0.2), radius: 15, y: 5)
//        )
//    }
//}
// 
//struct TabBarButton: View {
//    let item: TabItem
//    let isSelected: Bool
//    let action: () -> Void
// 
//    var body: some View {
//        Button(action: action) {
//            VStack(spacing: 4) {
//                Image(systemName: item.icon)
//                    .font(.system(size: 20))
//                Text(item.title)
//                    .font(.caption2)
//            }
//            .foregroundColor(isSelected ? .blue : .gray)
//            .scaleEffect(isSelected ? 1.1 : 1.0)
//        }
//    }
//}
//
//#Preview {
//    TabbarTest()
//}
