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
                    .font(.custom("GraphikTrial-Semibold", size: 15))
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
