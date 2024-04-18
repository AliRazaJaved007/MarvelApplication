//
//  Text.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-16.
//

import SwiftUI

struct CustomText: ViewModifier {
    let fontName: CustomFont
    let fontSize: CGFloat
    let alignment: TextAlignment
    let lineSpacing: CGFloat
    let kerning: CGFloat
    let fontWeight: Font.Weight
    let leadingPadding: CGFloat?
    let trailingPadding: CGFloat?

    func body(content: Content) -> some View {
        content
            .font(Font.custom(fontName.fontName(), size: fontSize))
            .multilineTextAlignment(alignment)
            .lineSpacing(lineSpacing)
            .kerning(kerning)
            .fontWeight(fontWeight)
            .padding(.leading, leadingPadding)
            .padding(.trailing, trailingPadding)
    }
}
