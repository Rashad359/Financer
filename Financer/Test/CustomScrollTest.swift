//
//  CustomScroll.swift
//  Financer
//
//  Created by Rashad on 22.05.26.
//

import SwiftUI

struct CustomScrollTest: View {
    @State private var offsets: [Int: CGFloat] = [:]
    @State private var startOffset: CGFloat = 0
    @State private var isDragging: Bool = false
    
    func dragGesture(for index: Int) -> some Gesture {
        DragGesture()
            .onChanged { value in
                if !isDragging {
                    startOffset = offsets[index, default: 0]
                    isDragging = true
                }
                
                offsets[index] = startOffset + value.translation.width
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
            VStack {
                ForEach(0..<8, id: \.self) { index in
                    HStack(spacing: 0) {
                        Text("Left")
                        
                        Spacer()
                        
                        Text("Right")
                    }
                    .padding()
                    .contentShape(Rectangle())
                    .offset(x: offsets[index, default: 0])
                    .gesture(dragGesture(for: index))
                    .overlay(alignment: .trailing) {
                        TestItem()
                            .opacity(-offsets[index, default: 0] / 60)
                            .padding(.top, 10)
                            .padding(.bottom, 10)
                            .padding(.trailing, 30)
                            .frame(width: -offsets[index, default: 0] - 15)
                    }
                    
                    
                    Divider()
                }
            }
            .roundedRectBackground(cornerRadius: 12, color: .green, lineWidth: 0)
            .clipped()
            .padding()
        
        Text("Offset \(offsets[0] ?? 0)")
    }
}

struct TestItem: View {
    var body: some View {
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.red)
                .frame(width: 40, height: 40)
                .overlay {
                    Image(systemName: "trash")
                }
    }
}

#Preview {
    CustomScrollTest()
}

#Preview("Test item") {
    TestItem()
}
