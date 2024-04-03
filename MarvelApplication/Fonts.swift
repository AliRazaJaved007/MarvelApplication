//
//  Fonts.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-03.
//

import SwiftUI

extension Text {
    func customTextStyle1() -> some View {
        self
            .font(Font.custom("Graphik", size: 17.36))
            .fontWeight(.bold)
            .multilineTextAlignment(.center)
            .lineSpacing(19.1)
            .tracking(1)
    }
    
    func customTextStyle2() -> some View {
        self
            .font(Font.custom("GraphikTrial-Regular", size: 13))
            .fontWeight(.regular)
            .lineSpacing(14.3)
            .kerning(-0.248) // Letter spacing
            .multilineTextAlignment(.leading)
    }
    
    func amountStyle() -> some View {
            self
                .font(Font.custom("Graphik", size: 13))
                .fontWeight(.medium)
                .foregroundColor(Color(red: 131/255, green: 117/255, blue: 117/255))
                .lineSpacing(14.3)
                .kerning(-0.1887) // Letter spacing
                .multilineTextAlignment(.leading)
        }
        
    func fillInAmountStyle() -> some View {
        self
            .font(Font.custom("Graphik", size: 11.32))
            .fontWeight(.medium)
            .foregroundColor(Color(red: 131/255, green: 117/255, blue: 117/255))
            .lineSpacing(12.45)
            .kerning(-0.1887) // Letter spacing
            .multilineTextAlignment(.leading)
    }
    func myGiftCard() -> some View {
        self
            .font(Font.custom("GraphikTrial-Semibold", size: 15))
            .fontWeight(.medium)
            .lineSpacing(16.5)
            .kerning(-0.222666666)
            .multilineTextAlignment(.leading)
    }
    
}

struct CustomTextStyle: ViewModifier {
    let fontName: String
    let fontSize: CGFloat
    let weight: Font.Weight
    let lineSpacing: CGFloat
    let kerning: CGFloat?
    let align: TextAlignment?
    func body(content: Content) -> some View {
        content
            .font(Font.custom(fontName, size: fontSize))
            .fontWeight(weight)
            .lineSpacing(lineSpacing)
            .kerning(kerning ?? 0)
            .multilineTextAlignment(align ?? .leading)
    }
}

struct CustomTextFieldStyle: TextFieldStyle {
    let fontName: String
    let fontSize: CGFloat
    
    init(fontName: String, fontSize: CGFloat) {
        self.fontName = fontName
        self.fontSize = fontSize
    }

    func _body(configuration: TextField<Self._Label>) -> some View {
        configuration
            .font(.custom(fontName, size: fontSize))
            .foregroundColor(.black)
            .multilineTextAlignment(.leading)
            .lineLimit(1)
            .textFieldStyle(RoundedBorderTextFieldStyle())
    }
}
