//
//  Images.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-18.
//

import SwiftUI

//struct ImagesSybmol: View {
//    let imageName: String
//    let width: CGFloat
//    let height: CGFloat
//    let foregroundColor: Color?
//
//    init(systemName: String, width: CGFloat, height: CGFloat, foregroundColor: Color? = nil) {
//        self.imageName = systemName
//        self.width = width
//        self.height = height
//        self.foregroundColor = foregroundColor
//    }
//
//    var body: some View {
//        Image(systemName: imageName)
//            .foregroundColor(foregroundColor ?? .black)
//            .frame(width: width, height: height)
//    }
//}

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
