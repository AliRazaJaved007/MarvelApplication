//
//  GiftCardInfo.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-04.
//

import SwiftUI

struct GiftCardInfo: View {
    var body: some View {
        ZStack{
            VStack(alignment: .leading){
                NavBarView(title: "MY PAGES")
                HeaderView()
                Spacer().frame(height: 40)
                VStack(alignment: .leading) {
                    TitleView()
                    UpperBodyView()
                    Spacer().frame(height: 20)
                    Rectangle()
                        .fill(Color.black)
                        .frame(height: 4)
                    Spacer().frame(height: 20)
                    MiddleBodyAmountView()
                    Spacer().frame(height: 10)
                    LowerBodyView()
                    Spacer()
                }
                .padding(.horizontal, 30)
                Spacer().frame(height: 10)
            }
        }
        CustomTabbarView()
    }
}

struct GiftCardInfo_Previews: PreviewProvider {
    static var previews: some View {
        GiftCardInfo()
    }
}

struct TitleView: View {
    var body: some View {
        HStack{
            Text("GIVE A GIFT CARD AWAY")
                .customText(fontName: .semibold, fontSize: 17.36, fontWeight: .bold)
            Spacer()
            Image(systemName: "gift")
                .resizable()
                .font(Font.system(size: 20).weight(.medium))
                .foregroundColor(.black)
                .frame(width: 49, height: 49)
        }
    }
}

struct UpperBodyView: View {
    @State private var data = eleventhData
    var body: some View {
        VStack(alignment: .leading, spacing: 10){
            ForEach(data, id: \.self) { index in
                Text(index)
                    .customText(fontName: .regular, fontSize: 13)
            }
        }
        .frame(alignment: .leading)
    }
}

struct MiddleBodyAmountView: View {
    var body: some View {
        HStack{
            Text("AMOUNT")
                .customText(fontName: .medium, fontSize: 13)
            Text("(Fill in amount)")
                .customText(fontName: .medium, fontSize: 11)
                .foregroundColor(Color.customGrayColor)
            Spacer()
            Text("500")
                .customText(fontName: .medium, fontSize: 13)
                .foregroundColor(.gray)
            Spacer().frame(width: 40)
            Text("SEK")
                .customText(fontName: .medium, fontSize: 13)
                .padding(.trailing, 15)
        }
    }
}

struct LowerBodyView: View {
    @State private var recieptData = eleventhDataReciept
    var body: some View {
        VStack(spacing: 10){
            ForEach(recieptData, id: \.0) {index in
                HStack{
                    Text(index.0)
                        .customText(fontName: .medium, fontSize: 11)
                        .foregroundColor(Color.customGrayColor)
                        .padding(.leading, 0)
                    Spacer()
                    Text(index.1)
                        .customText(fontName: .medium, fontSize: 11)
                        .foregroundColor(Color.customGrayColor)
                        .padding(.trailing, 15)
                }
            }
        }
    }
}
