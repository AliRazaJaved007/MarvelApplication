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
            .customText(fontName: .medium, fontSize: 20)
            .foregroundColor(.white)
            .frame(width: 330, height: 70)
            .background(color)
            .onTapGesture {
                onClick()
            }
    }
}

struct BottomButtonsView: View {
    var body: some View {
        HStack(){
            bottomTabs(buttonName: "ABOUT ME", onClick: {})
            Spacer()
            bottomTabs(buttonName: "VALUE CREDITS", onClick: {})
            Spacer()
            bottomTabs(buttonName: "GIFT CARDS", onClick: {})
        }
        .padding(.horizontal, 20)
        .frame(height: 45)
        .background(Color.customBottomTabsColor)
    }
}

struct bottomTabs: View {
    var buttonName: String
    var onClick: () -> Void

    var body: some View {
        Text(buttonName)
            .customText(fontName: .light, fontSize: 13, fontWeight: .regular)
            .foregroundColor(.customDarkGrayColor)
            .onTapGesture {
                onClick()
            }
    }
}
