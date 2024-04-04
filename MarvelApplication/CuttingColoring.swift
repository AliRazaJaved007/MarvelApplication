//
//  CuttingColoring.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-04.
//

import SwiftUI

struct CuttingColoring: View {
    @State private var title = "CUTTING & COLORING"
    @State private var subTitle = "AVAILABLE STHLM"
    @State private var code = "Skeppargatan 27"
    @State private var address = "114 52 Stockholm"
    var body: some View {
        VStack{
            NavBarView(title: "MY PAGES")
            HeaderView()
            Spacer().frame(height: 20)
            HStack {
                Spacer()
                Text("2700 SEK")
                    .modifier(CustomTextStyle(
                        fontName: "GraphikTrial-Light",
                        fontSize: 12,
                        weight: .regular,
                        lineSpacing: 13.2,
                        kerning: -0.222666666,
                        align: .leading))
                .foregroundColor(Color(UIColor(red: 131/255, green: 117/255, blue: 117/255, alpha: 1)))
            }
            .padding(.trailing, 35)
            MiddleBodyView(title: title, subTitle: subTitle, code: code, address: address)
            Spacer().frame(height: 50)
            BottomBodyView()
            Spacer().frame(height: 100)
            Spacer()
        }
    }
}

struct CuttingColoring_Previews: PreviewProvider {
    static var previews: some View {
        CuttingColoring()
    }
}
