//
//  Button.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-16.
//

import SwiftUI

struct ButtonView: View {
    var buttonName: String
    var color: Color
    var onClick: () -> Void

    var body: some View {
        Text(buttonName)
            .font(.system(size: 20, weight: .medium, design: .default))
            .foregroundColor(.white)
            .frame(width: 330, height: 70)
            .background(color)
            .onTapGesture {
                onClick()
            }
    }
}
