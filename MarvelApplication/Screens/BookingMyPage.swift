//
//  BookingMyPage.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-03.
//

import SwiftUI

struct BookingMyPage: View {
    var body: some View {
        VStack{
            Spacer().frame(height: 20)
            NavBarView(title: "MY PAGES")
            HeaderView()
            Spacer().frame(height: 50)
            MiddleBodyView(title: "ACRYLIC NAILS WITH WHITE\nTIPS", subTitle: "FIVE FIVE NAILS", code: "Jakobsbergsgatan 13", address: "111 43 Stockholm")
            Spacer().frame(height: 50)
            BottomBodyView()
            Spacer().frame(minHeight: 60, maxHeight: 100)
            Button{
                
            } label: {
                Text("BOOK AGAIN")
                    .font(.system(size: 17, weight: .bold, design: .default))
                    .foregroundColor(.black)
            }
            Spacer()
        }
    }
}

struct BookingMyPage_Previews: PreviewProvider {
    static var previews: some View {
        BookingMyPage()
    }
}

struct MiddleBodyView: View {
    let title: String
    let subTitle: String
    let code: String
    let address: String
    var body: some View {
        HStack{
            Spacer().frame(width: 8)
            VStack(alignment: .leading, spacing: 9){
                Text(title)
                    .customText(fontName: "Graphik-Thin-Trial", fontSize: 16, fontWeight: .medium)
                Text(subTitle)
                    .customText(fontName: "Graphik-Thin-Trial", fontSize: 16, fontWeight: .medium)
                    .foregroundColor(Color.customPinkColor)
                Text(code)
                Text(address)
            }
            Spacer()
            Image("imageMap")
                .renderingMode(.original)
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: 100, height: 100)
                .clipShape(Circle())
                .padding(.bottom, 25)
            Spacer().frame(width: 10)
        }
        .padding(.horizontal, 18)
    }
}

struct BottomBodyView: View {
    var body: some View {
        HStack{
            VStack(alignment: .leading, spacing: 20){
                Text("Start")
                    .customText(fontName: "GraphikTrial-Light", fontSize: 14)
                    .foregroundColor(Color.customGrayColor)
                Spacer().frame(height: 5)
                VStack(alignment: .leading) {
                    Text("Wed 3 Dec 2016")
                        .customText(fontName: "GraphikTrial-Bold", fontSize: 16, fontWeight: .medium)
                        .foregroundColor(Color.customLightGrayColor)
                    Text("At 10.40")
                        .customText(fontName: "GraphikTrial-Bold", fontSize: 16, fontWeight: .medium)
                        .foregroundColor(Color.customLightGrayColor)
                }
                Text("Reservation")
                    .customText(fontName: "GraphikTrial-Light", fontSize: 14, alignment: .leading)
                    .foregroundColor(Color.customLightGrayColor)
                Text("Cost of booking")
                    .customText(fontName: "GraphikTrial-Light", fontSize: 14, alignment: .leading)
                    .foregroundColor(Color.customLightGrayColor)
                Text("Payment methods")
                    .customText(fontName: "GraphikTrial-Light", fontSize: 14, alignment: .leading)
                    .foregroundColor(Color.customLightGrayColor)
                Text("+46 8 4114711")
                    .customText(fontName: "GraphikTrial-Bold", fontSize: 16, fontWeight: .medium)
                    .foregroundColor(Color.customDarkGrayColor)
                Text("Practitioner")
                    .customText(fontName: "GraphikTrial-Light", fontSize: 14, alignment: .leading)
                    .foregroundColor(Color.customLightGrayColor)
            }
            Spacer()
            VStack(alignment: .leading, spacing: 18){
                Text("Clear")
                    .customText(fontName: "GraphikTrial-Light", fontSize: 14, alignment: .leading)
                    .foregroundColor(Color.customGrayColor)
                Spacer().frame(height: 5)
                VStack(alignment: .leading) {
                    Text("Wed 3 Dec 2016")
                        .customText(fontName: "GraphikTrial-Bold", fontSize: 16, fontWeight: .medium)
                        .foregroundColor(Color.customLightGrayColor)
                    Text("At 10.40")
                        .customText(fontName: "GraphikTrial-Bold", fontSize: 16, fontWeight: .medium)
                        .foregroundColor(Color.customLightGrayColor)
                }
                Text("BA app")
                    .customText(fontName: "GraphikTrial-Light", fontSize: 14, alignment: .leading)
                    .foregroundColor(Color.customLightGrayColor)
                Text("SEK 550")
                    .customText(fontName: "GraphikTrial-Bold", fontSize: 16, fontWeight: .medium)
                    .foregroundColor(Color.customLightGrayColor)
                Text("Cash payment")
                    .customText(fontName: "GraphikTrial-Bold", fontSize: 16, fontWeight: .medium)
                    .foregroundColor(Color.customLightGrayColor)
                HStack(spacing: 20){
                    Image(systemName: "phone")
                        .resizable()
                        .font(Font.system(size: 20).weight(.medium))
                        .foregroundColor(.black)
                        .frame(width: 20, height: 20)
                    Image(systemName: "message")
                        .resizable()
                        .foregroundColor(.black)
                        .frame(width: 20, height: 20)
                }
                HStack(spacing: 50){
                    Text("Mika")
                        .customText(fontName: "GraphikTrial-Bold", fontSize: 16, fontWeight: .medium)
                        .foregroundColor(Color.customLightGrayColor)
                    Image(systemName: "chevron.forward")
                        .frame(width: 20, height: 15)
                }
            }
            Spacer().frame(width: 10)
        }
        .padding(.horizontal, 30)
    }
}
