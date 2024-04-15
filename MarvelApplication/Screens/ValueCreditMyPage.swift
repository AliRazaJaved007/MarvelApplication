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
            BackgroundView(startColor: Color(red: 146/255, green: 146/255, blue: 146/255), endColor: Color(red: 230/255, green: 230/255, blue: 230/255))
            VStack(alignment: .leading){
                NavBarView(title: "MY PAGES")
                HeaderView()
                Spacer().frame(height: 100)
                Text("VALUE CREDIT")
                    .customText(fontName: "GraphikTrial-Semibold", fontSize: 15, fontWeight: .semibold)
                    .padding(.leading, 30)
                Spacer().frame(height: 40)
                BodyView(amount: "Recommended friend", from: "Email")
                Spacer()
            }
        }
    }
}

struct ValueCreditMyPage_Previews: PreviewProvider {
    static var previews: some View {
        ValueCreditMyPage()
    }
}

struct BodyView: View {
    let leftData = ["Issued on", "Valid from", "18/3/2017", "Value code", "Total", "Recommended friend", "Email"]
    let rightData = ["18/4/2018", "Valid until.", "18/6/2018 ", "CBT5432", "SEK 50", "Susan Petterson", "susanne34gmail.com"]
    public var amount: String
    public var from: String
    var body: some View {
        HStack{
            VStack(alignment: .leading, spacing: 4){
                Text("Issued on")
                    .customText(fontName: "GraphikTrial-Light", fontSize: 13, fontWeight: .regular)
                    .foregroundColor(Color.customNormalGrayColor)
                Spacer().frame(height: 22)
                Text("Valid from")
                    .customText(fontName: "GraphikTrial-Light", fontSize: 13, fontWeight: .regular)
                    .foregroundColor(Color.customNormalGrayColor)
                Text("18/3/2017")
                    .customText(fontName: "GraphikTrial-Light", fontSize: 13, fontWeight: .regular)
                    .foregroundColor(Color.customNormalGrayColor)
                Text("Value code")
                    .customText(fontName: "GraphikTrial-Light", fontSize: 13, fontWeight: .regular)
                    .foregroundColor(Color.customNormalGrayColor)
                Spacer().frame(height: 22)
                Text("Total ")
                    .customText(fontName: "GraphikTrial-Light", fontSize: 13, fontWeight: .regular)
                    .foregroundColor(Color.customNormalGrayColor)
                Text(amount)
                    .customText(fontName: "GraphikTrial-Light", fontSize: 13, fontWeight: .regular)
                    .foregroundColor(Color.customNormalGrayColor)
                Text(from)
                    .customText(fontName: "GraphikTrial-Light", fontSize: 13, fontWeight: .regular)
                    .foregroundColor(Color.customNormalGrayColor)
            }
            .frame(width: 140, alignment: .leading)
            .padding(.leading, 30)
            Spacer()
            VStack(alignment: .leading, spacing: 4){
                Text("18/4/2018")
                    .customText(fontName: "GraphikTrial-Light", fontSize: 13, fontWeight: .regular)
                    .foregroundColor(Color.customNormalGrayColor)
                Spacer().frame(height: 22)
                Text("Valid until. ")
                    .customText(fontName: "GraphikTrial-Light", fontSize: 13, fontWeight: .regular)
                    .foregroundColor(Color.customNormalGrayColor)
                Text("18/6/2018 ")
                    .customText(fontName: "GraphikTrial-Light", fontSize: 13, fontWeight: .regular)
                    .foregroundColor(Color.customNormalGrayColor)
                Text("CBT5432")
                    .customText(fontName: "GraphikTrial-Light", fontSize: 13, fontWeight: .regular)
                    .foregroundColor(Color.customNormalGrayColor)
                Spacer().frame(height: 22)
                Text("SEK 50")
                    .customText(fontName: "GraphikTrial-Light", fontSize: 13, fontWeight: .regular)
                    .foregroundColor(Color.customNormalGrayColor)
                Text("Susan Petterson")
                    .customText(fontName: "GraphikTrial-Light", fontSize: 13, fontWeight: .regular)
                    .foregroundColor(Color.customNormalGrayColor)
                Text("susanne34gmail.com")
                    .customText(fontName: "GraphikTrial-Light", fontSize: 13, fontWeight: .regular)
                    .foregroundColor(Color.customNormalGrayColor)
            }
            .padding(.trailing, 20 )
        }
    }
}
