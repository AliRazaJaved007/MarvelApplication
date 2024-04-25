//
//  ValueCreditMyPage.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-04.
//

import SwiftUI

struct ValueCreditMyPage: View {
    var body: some View {
        ZStack{
            BackgroundView(startColor: .customBGTopColor, endColor: .customBGBottomColor)
            VStack(alignment: .leading){
                NavBarView(title: LocalizationKeys.myPages.localized())
                HeaderView()
                Spacer().frame(height: 100)
                Text(LocalizationKeys.valueCreditTitle.localized())
                    .customText(fontName: .semibold, fontSize: 15, fontWeight: .semibold, leftPadding: 20)
                Spacer().frame(height: 40)
                BodyView(amount: LocalizationKeys.recommendedFriend.localized(), from: LocalizationKeys.email.localized())
                Spacer()
            }
            .navigationBarHidden(true)
        }
    }
}

struct ValueCreditMyPage_Previews: PreviewProvider {
    static var previews: some View {
        ValueCreditMyPage()
    }
}

struct BodyView: View {
    public var amount: String
    public var from: String
    var body: some View {
        HStack{
            VStack(alignment: .leading, spacing: 4){
                Text(LocalizationKeys.issuedOn.localized())
                    .customText(fontName: .light, fontSize: 13, fontWeight: .regular)
                    .foregroundColor(.customNormalGrayColor)
                Spacer().frame(height: 22)
                Text(LocalizationKeys.validFrom.localized())
                    .customText(fontName: .light, fontSize: 13, fontWeight: .regular)
                    .foregroundColor(.customNormalGrayColor)
                Text("18/3/2017")
                    .customText(fontName: .light, fontSize: 13, fontWeight: .regular)
                    .foregroundColor(.customNormalGrayColor)
                Text(LocalizationKeys.valueCode.localized())
                    .customText(fontName: .light, fontSize: 13, fontWeight: .regular)
                    .foregroundColor(.customNormalGrayColor)
                Spacer().frame(height: 22)
                Text(LocalizationKeys.total.localized())
                    .customText(fontName: .light, fontSize: 13, fontWeight: .regular)
                    .foregroundColor(.customNormalGrayColor)
                Text(amount)
                    .customText(fontName: .light, fontSize: 13, fontWeight: .regular)
                    .foregroundColor(.customNormalGrayColor)
                Text(from)
                    .customText(fontName: .light, fontSize: 13, fontWeight: .regular)
                    .foregroundColor(.customNormalGrayColor)
            }
            .frame(width: 140, alignment: .leading)
            .padding(.leading, 20)
            Spacer()
            VStack(alignment: .leading, spacing: 4){
                Text("18/4/2018")
                    .customText(fontName: .light, fontSize: 13, fontWeight: .regular)
                    .foregroundColor(.customNormalGrayColor)
                Spacer().frame(height: 22)
                Text(LocalizationKeys.validUntil.localized())
                    .customText(fontName: .light, fontSize: 13, fontWeight: .regular)
                    .foregroundColor(.customNormalGrayColor)
                Text("18/6/2018 ")
                    .customText(fontName: .light, fontSize: 13, fontWeight: .regular)
                    .foregroundColor(.customNormalGrayColor)
                Text("CBT5432")
                    .customText(fontName: .light, fontSize: 13, fontWeight: .regular)
                    .foregroundColor(.customNormalGrayColor)
                Spacer().frame(height: 22)
                Text(LocalizationKeys.amountSEK.localized())
                    .customText(fontName: .light, fontSize: 13, fontWeight: .regular)
                    .foregroundColor(.customNormalGrayColor)
                Text("Susan Petterson")
                    .customText(fontName: .light, fontSize: 13, fontWeight: .regular)
                    .foregroundColor(.customNormalGrayColor)
                Text("susanne34gmail.com")
                    .customText(fontName: .light, fontSize: 13, fontWeight: .regular)
                    .foregroundColor(.customNormalGrayColor)
            }
            .padding(.trailing, 20 )
        }
    }
}
