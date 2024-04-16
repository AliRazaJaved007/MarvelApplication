//
//  Fonts.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-03.
//

import SwiftUI

enum CustomFont {
    case regular
    case regularItalic
    case thin
    case extralight
    case light
    case medium
    case semibold
    case semiboldItalic
    case bold
    
    func fontName() -> String {
        switch self {
        case .regular:
            return "GraphikTrial-Regular"
        case .regularItalic:
            return "GraphikTrial-RegularItalic"
        case .thin:
            return "GraphikTrial-Thin"
        case .extralight:
            return "GraphikTrial-Extralight"
        case .light:
            return "GraphikTrial-Light"
        case .medium:
            return "GraphikTrial-Medium"
        case .semibold:
            return "GraphikTrial-Semibold"
        case .semiboldItalic:
            return "GraphikTrial-SemiboldItalic"
        case .bold:
            return "GraphikTrial-Bold"
        }
    }
}
