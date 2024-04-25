//
//  GiftCardCodeInstructions.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-18.
//

import SwiftUI

struct GiftCardCodeInstructions: View {
    @State private var data = textDataFourFive
    var body: some View {
        ZStack{
            VStack(alignment: .leading){
                NavBarView(title: LocalizationKeys.myPages.localized())
                HeaderView()
                Spacer().frame(height: 15)
                myGiftCardBodyView()
                Divider()
                Spacer().frame(height: 50)
                VStack{
                    NavigationLink(destination: GiftCardCodePaymentInstructions()){
                        CrossButtonView()
                    }
                    TextDataView(data: data, align: .leading)
                }
                Spacer()
                BottomButtonsView()
            }
        }
        .navigationBarHidden(true)
        CustomTabbarView()
    }
}

struct GiftCardCodeInstructions_Previews: PreviewProvider {
    static var previews: some View {
        GiftCardCodeInstructions()
    }
}

struct myGiftCardBodyView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 10){
            HStack{
                Text(LocalizationKeys.myGiftCard.localized())
                    .customText(fontName: .semibold , fontSize: 15, fontWeight: .medium)
                    .foregroundColor(.customDarkGrayColor)
                Spacer()
                Text("2700 " + LocalizationKeys.sek.localized())
                    .customText(fontName: .light , fontSize: 12, fontWeight: .regular)
                    .foregroundColor(.customLightGrayColor)
            }
            Text(LocalizationKeys.sumTotal.localized())
                .customText(fontName: .semibold , fontSize: 12, fontWeight: .medium)
                .foregroundColor(.customPinkColor)
        }
        .padding(.horizontal, 37)
    }
}

struct TextDataView: View {
    let data: String
    let align: HorizontalAlignment?
    var body: some View {
        VStack(alignment: align ?? .leading){
            Spacer().frame(height: 20)
            Text(data)
                .customText(fontName: .regular , fontSize: 14, fontWeight: .regular)
                .foregroundColor(.customGrayColor)
            
        }
        .padding(.horizontal, 33)
    }
}

struct CrossButtonView: View {
    var body: some View {
        HStack{
            Spacer()
            Image(systemName: "multiply")
                .propIcons(width: 20, height: 20, foregroundColor: .black)
                .padding(.horizontal, 35)
        }
    }
}

