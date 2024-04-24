//
//  Images.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-18.
//

import SwiftUI

extension Image {
    func propIcons(width: CGFloat, height: CGFloat, foregroundColor: Color? = nil) -> some View {
        self
            .resizable()
            .foregroundColor(foregroundColor)
            .frame(width: width, height: height)
    }
    
    func propImage(width: CGFloat, height: CGFloat) -> some View {
        self
            .renderingMode(.original)
            .resizable()
            .aspectRatio(contentMode: .fill)
            .frame(width: width, height: height)
            .clipShape(Circle())
    }
}
