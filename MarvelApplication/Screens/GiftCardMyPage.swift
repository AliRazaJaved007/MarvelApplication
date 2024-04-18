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
                NavBarView(title: "MY PAGES")
                HeaderView()
                Spacer().frame(height: 100)
                Text("GIFT CARD")
                    .customText(fontName: .semibold, fontSize: 15, fontWeight: .medium, leadingPadding: 30)
                    .foregroundColor(.customPinkColor)
                Spacer().frame(height: 40)
                BodyView(amount: "Amount ", from: "From")
                Spacer()
                BottomButtonsView()
            }
        }
        CustomTabbarView()
    }
}

struct GiftCardMyPage_Previews: PreviewProvider {
    static var previews: some View {
        GiftCardMyPage()
    }
}


