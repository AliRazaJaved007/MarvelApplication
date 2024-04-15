//
//  SumTotal1.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-04.
//

import SwiftUI

struct SumTotal1: View {
    @State private var data = textDataFourFive
    var body: some View {
        ZStack{
            VStack(alignment: .leading){
                NavBarView(title: "MY PAGES")
                HeaderView()
                Spacer().frame(height: 15)
                myGiftCardBodyView()
                Divider()
                Spacer().frame(height: 50)
                VStack{
                    CrossButtonView()
                    TextDataView(data: data, align: .leading)
                }
                Spacer()
                BottomButtonsView()
            }
        }
        CustomTabbarView()
    }
}

struct SumTotal1_Previews: PreviewProvider {
    static var previews: some View {
        SumTotal1()
    }
}

struct myGiftCardBodyView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 10){
            HStack{
                Text("MY GIFT CARD")
                    .customText(fontName: "GraphikTrial-Semibold", fontSize: 15, fontWeight: .medium)
                    .foregroundColor(Color.customDarkGrayColor)
                Spacer()
                Text("2700 SEK")
                    .customText(fontName: "GraphikTrial-Light", fontSize: 12, fontWeight: .regular)
                    .foregroundColor(Color.customLightGrayColor)
            }
            Text("SUM TOTAL")
                .customText(fontName: "GraphikTrial-Semibold", fontSize: 12, fontWeight: .medium)
                .foregroundColor(Color.customPinkColor)
        }
        .padding(.horizontal, 37)
    }
}

struct TextDataView: View {
    let data: String
    let align: TextAlignment?
    var body: some View {
        VStack(alignment: .trailing){
            Spacer().frame(height: 20)
            Text(data)
                .customText(fontName: "GraphikTrial-Regular", fontSize: 14, fontWeight: .regular)
                .foregroundColor(Color.customGrayColor)
        }
        .padding(.horizontal, 33)
    }
}

struct CrossButtonView: View {
    var body: some View {
        HStack{
            Spacer()
            Button(action: {
            }) {
                Image(systemName: "multiply")
                    .resizable()
                    .frame(width: 20, height: 20)
                    .foregroundColor(.black)
            }
            .padding(.horizontal, 35)
        }
    }
}

