//
//  HotFixing.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-04.
//

import SwiftUI

struct CustomText: ViewModifier {
    let fontName: String
    let fontSize: CGFloat
    let alignment: TextAlignment
    let lineSpacing: CGFloat
    let kerning: CGFloat
    let fontWeight: Font.Weight

    func body(content: Content) -> some View {
        content
            .font(Font.custom(fontName, size: fontSize))
            .multilineTextAlignment(alignment)
            .lineSpacing(lineSpacing)
            .kerning(kerning)
            .fontWeight(fontWeight)
    }
}

extension Text {
    func customText(fontName: String, fontSize: CGFloat, alignment: TextAlignment = .leading, lineSpacing: CGFloat = 8.6, kerning: CGFloat = 0.03, fontWeight: Font.Weight = .regular) -> some View {
        self.modifier(CustomText(fontName: fontName, fontSize: fontSize, alignment: alignment, lineSpacing: lineSpacing, kerning: kerning, fontWeight: fontWeight))
    }
}

extension Color {
    static var customLightGrayColor: Color {
        Color(red: 142/255, green: 134/255, blue: 134/255)
    }
    
    static var customPinkColor: Color {
        Color(red: 237/255, green: 152/255, blue: 152/255)
    }
    
    static var customGrayColor: Color {
        Color(red: 131/255, green: 117/255, blue: 117/255)
    }
    
    static var customDarkGrayColor: Color {
        Color(red: 0.3764705956, green: 0.3803921639, blue: 0.3882353008)
    }
    static var customNormalGrayColor: Color {
        Color(red: 109/255, green: 110/255, blue: 112/255)
    }
    static var customBottomTabsColor: Color {
        Color(red: 239/255, green: 247/255, blue: 245/255)
    }
    static var customHairTypesColor: Color {
        Color(red: 74/255, green: 74/255, blue: 74/255)
    }
    static var customGrayTextColor: Color {
        Color(red: 79/255, green: 74/255, blue: 74/255)
    }
    static var customTextFieldColor: Color {
        Color(red: 247/255, green: 247/255, blue: 247/255)
    }
}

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
