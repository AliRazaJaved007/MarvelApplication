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
                    .customText(fontName: "GraphikTrial-Semibold", fontSize: 15, fontWeight: .medium)
                    .foregroundColor(Color.customPinkColor)
                    .padding(.leading, 30)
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

struct BottomButtonsView: View {
    var body: some View {
        HStack(){
            //Spacer()
            Button{
            } label: {
                Text("ABOUT ME")
                    .customText(fontName: "GraphikTrial-Light", fontSize: 13, fontWeight: .regular)
                    .foregroundColor(.black)
                    .frame(minHeight: 30)
            }
            Spacer()
            Button{
            } label: {
                Text("VALUE CREDITS")
                    .customText(fontName: "GraphikTrial-Light", fontSize: 13, fontWeight: .regular)
                    .foregroundColor(.black)
                    .frame(minHeight: 30)
            }
            Spacer()
            Button{
            } label: {
                Text("GIFT CARDS")
                    .customText(fontName: "GraphikTrial-Light", fontSize: 13, fontWeight: .regular)
                    .foregroundColor(.black)
                    .frame(minHeight: 30)
            }
        }
        .padding(.horizontal, 40)
        .frame(height: 45)
        .background(Color.customBottomTabsColor)
    }
}

