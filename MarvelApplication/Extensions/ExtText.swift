//
//  ExtensionText.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-16.
//

import SwiftUI

extension Text {
    func customText(fontName: CustomFont, fontSize: CGFloat, alignment: TextAlignment = .leading, lineSpacing: CGFloat = 8.6, kerning: CGFloat = 0.03, fontWeight: Font.Weight = .regular, leadingPadding: CGFloat? = 0, trailingPadding: CGFloat? = 0) -> some View {
        self.modifier(CustomText(fontName: fontName, fontSize: fontSize, alignment: alignment, lineSpacing: lineSpacing, kerning: kerning, fontWeight: fontWeight, leadingPadding: leadingPadding, trailingPadding: trailingPadding))
    }
}
