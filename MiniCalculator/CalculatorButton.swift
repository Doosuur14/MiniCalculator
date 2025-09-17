//
//  CalculatorButton.swift
//  MiniCalculator
//
//  Created by Faki Doosuur Doris on 17.09.2025.
//

import SwiftUI

struct CalculatorButton: View {
    var label: String
    var color: Color = .gray.opacity(0.2)
    var size: CGFloat
    var widthMultiplier: CGFloat = 1
    var action: () -> Void


    var body: some View {
        Button(action: action) {
            Text(label)
                .font(.title)
                .frame(width: size, height: size)
//                .frame(width:70 * widthMultiplier, height: 70)
                .background(color)
                .foregroundColor(.white)
        }
    }

}
