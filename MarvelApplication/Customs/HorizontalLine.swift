//
//  HorizontalLine.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-18.
//

import SwiftUI

struct HorizontalLine: View {
    var height: CGFloat
    var width: CGFloat?
    var color: Color?
    
    var body: some View {
        Rectangle()
            .fill(color ?? Color.gray)
            .frame(width: width ?? width, height: height)
    }
}

   // .fill(color ?? Color.gray)
