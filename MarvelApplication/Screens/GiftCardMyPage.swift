//
//  GiftCardMyPage.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-04.
//

import SwiftUI

struct GiftCardMyPage: View {
    var body: some View {
        ZStack{
            VStack(alignment: .leading){
                NavBarView(title: LocalizationKeys.myPages.localized())
                HeaderView()
                Spacer().frame(height: 100)
                Text(LocalizationKeys.giftCard.localized())
                    .customText(fontName: .semibold, fontSize: 15, fontWeight: .medium, leftPadding: 20)
                    .foregroundColor(.customPinkColor)
                Spacer().frame(height: 40)
                BodyView(amount: LocalizationKeys.amount.localized(), from: LocalizationKeys.from.localized())
                Spacer()
                BottomButtonsView()
            }
        }
        .navigationBarHidden(true)
        CustomTabbarView()
    }
}

struct GiftCardMyPage_Previews: PreviewProvider {
    static var previews: some View {
        GiftCardMyPage()
    }
}


