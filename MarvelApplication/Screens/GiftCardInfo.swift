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
                NavBarView(title: LocalizationKeys.myPages.localized())
                HeaderView()
                Spacer().frame(height: 40)
                VStack(alignment: .leading) {
                    TitleView()
                    UpperBodyView()
                    Spacer().frame(height: 20)
                    HorizontalLine(height: 4, color: .black)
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
        .navigationBarHidden(true)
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
            Text(LocalizationKeys.giveAGiftCardAway.localized())
                .customText(fontName: .semibold, fontSize: 17.36, fontWeight: .bold)
            Spacer()
            Image(systemName: "gift")
                .propIcons(width: 49, height: 49)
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
            Text(LocalizationKeys.amount.localized())
                .customText(fontName: .medium, fontSize: 13, fontWeight: .medium)
                .foregroundColor(.customGrayColor)
            Text(LocalizationKeys.fillInAmount.localized())
                .customText(fontName: .medium, fontSize: 10)
                .foregroundColor(.customGrayColor)
            Text("500")
                .customText(fontName: .medium, fontSize: 13)
                .foregroundColor(.gray)
            Spacer()
            Text(LocalizationKeys.sek.localized())
                .customText(fontName: .medium, fontSize: 13, fontWeight: .medium)
                .foregroundColor(.customGrayColor)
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
                        .customText(fontName: .medium, fontSize: 11, fontWeight: .medium)
                        .foregroundColor(.customDarkGrayColor)
                    Spacer()
                    Text(index.1)
                        .customText(fontName: .medium, fontSize: 11, fontWeight: .medium)
                        .foregroundColor(.customDarkGrayColor)
                }
            }
        }
    }
}
