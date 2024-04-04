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
                    //TitleTextView()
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
                    .modifier(CustomTextStyle(
                        fontName: "GraphikTrial-Medium",
                        fontSize: 15,
                        weight: .medium,
                        lineSpacing: 16.5,
                        kerning: -0.222666666,
                        align: .leading))
                    .foregroundColor(Color(UIColor(red: 131/255, green: 117/255, blue: 117/255, alpha: 1)))
                Spacer()
                Text("2700 SEK")
                    .modifier(CustomTextStyle(
                        fontName: "GraphikTrial-Light",
                        fontSize: 12,
                        weight: .regular,
                        lineSpacing: 13.2,
                        kerning: -0.222666666,
                        align: .leading))
                    .foregroundColor(Color(UIColor(red: 131/255, green: 117/255, blue: 117/255, alpha: 1)))
            }
            Text("SUM TOTAL")
                .modifier(CustomTextStyle(
                    fontName: "GraphikTrial-Medium",
                    fontSize: 12,
                    weight: .regular,
                    lineSpacing: 13.5,
                    kerning: -0.222666666,
                    align: .leading))
                .foregroundColor(Color(red: 237/255, green: 152/255, blue: 152/255))
            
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
                .modifier(CustomTextStyle(
                    fontName: "GraphikTrial-Regular",
                    fontSize: 14,
                    weight: .regular,
                    lineSpacing: 7,
                    kerning: -0.222666666,
                    align: align))
                .foregroundColor(Color(UIColor(red: 131/255, green: 117/255, blue: 117/255, alpha: 1)))
            
            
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
                    .font(.custom("GraphikTrial-Medium", size: 10))
                    .foregroundColor(.black)
            }
            .padding(.horizontal, 35)
        }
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
