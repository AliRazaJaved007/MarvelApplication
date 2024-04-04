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
                    .font(.custom("GraphikTrial-Semibold", size: 15))
                    .foregroundColor(Color(red: 237/255, green: 152/255, blue: 152/255))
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
                    .font(.system(size: 13, weight: .regular, design: .default))
                    .foregroundColor(.black)
                    .frame(minHeight: 30)
            }
            Spacer()
            Button{
            } label: {
                Text("VALUE CREDITS")
                    .font(.system(size: 13, weight: .regular, design: .default))
                    .foregroundColor(.black)
                    .frame(minHeight: 30)
            }
            Spacer()
            Button{
            } label: {
                Text("GIFT CARDS")
                    .font(.system(size: 13, weight: .regular, design: .default))
                    .foregroundColor(.black)
                    .frame(minHeight: 30)
            }
        }
        .padding(.horizontal, 40)
        .frame(height: 45)
        .background(Color(red: 239/255, green: 247/255, blue: 245/255))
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
                    .font(.custom("GraphikTrial-Light", size: 14))
                Spacer().frame(height: 22)
                Text("Valid from")
                    .font(.custom("GraphikTrial-Light", size: 14))
                Text("18/3/2017")
                    .font(.custom("GraphikTrial-Light", size: 14))
                Text("Value code")
                    .font(.custom("GraphikTrial-Light", size: 14))
                Spacer().frame(height: 22)
                Text("Total ")
                    .font(.custom("GraphikTrial-Light", size: 14))
                Text(amount)
                    .font(.custom("GraphikTrial-Light", size: 14))
                Text(from)
                    .font(.custom("GraphikTrial-Light", size: 13))
            }
            .frame(width: 140, alignment: .leading)
            .padding(.leading, 30)
            Spacer()
            VStack(alignment: .leading, spacing: 4){
                Text("18/4/2018")
                    .font(.custom("GraphikTrial-Light", size: 13))
                Spacer().frame(height: 22)
                Text("Valid until. ")
                    .font(.custom("GraphikTrial-Light", size: 13))
                Text("18/6/2018 ")
                    .font(.custom("GraphikTrial-Light", size: 13))
                Text("CBT5432")
                    .font(.custom("GraphikTrial-Light", size: 13))
                Spacer().frame(height: 22)
                Text("SEK 50")
                    .font(.custom("GraphikTrial-Light", size: 13))
                Text("Susan Petterson")
                    .font(.custom("GraphikTrial-Light", size: 13))
                Text("susanne34gmail.com")
                    .font(.custom("GraphikTrial-Light", size: 13))
            }
            .padding(.trailing, 20 )
        }
    }
}
