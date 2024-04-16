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
                    .modifier(CustomTextStyle(
                        fontName: "Graphik-Thin-Trial",
                        fontSize: 16,
                        weight: .regular,
                        lineSpacing: 6,
                        kerning: -0.222666666,
                        align: .leading))
                    .lineLimit(nil)
                Text(subTitle)
                    .font(.custom("Graphik-Thin-Trial", size: 16))
                    .foregroundColor(Color(red: 237/255, green: 152/255, blue: 152/255))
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
                    .modifier(CustomTextStyle(
                        fontName: "GraphikTrial-Light",
                        fontSize: 14,
                        weight: .regular,
                        lineSpacing: 21.1,
                        kerning: 0.03,
                        align: .leading))
                    .foregroundColor(Color(UIColor(red: 131/255, green: 117/255, blue: 117/255, alpha: 1)))
                VStack(alignment: .leading) {
                    Text("Wed 3 Dec 2016")
                        .modifier(CustomTextStyle(
                            fontName: "GraphikTrial-Bold",
                            fontSize: 16,
                            weight: .medium,
                            lineSpacing: 8.6,
                            kerning: 0.03,
                            align: .leading))
                    .foregroundColor(Color(UIColor(red: 131/255, green: 117/255, blue: 117/255, alpha: 1)))
                    Text("At 10.40")
                        .modifier(CustomTextStyle(
                            fontName: "GraphikTrial-Bold",
                            fontSize: 16,
                            weight: .medium,
                            lineSpacing: 8.6,
                            kerning: 0.03,
                            align: .leading))
                    .foregroundColor(Color(UIColor(red: 131/255, green: 117/255, blue: 117/255, alpha: 1)))
                }
                Text("Reservation")
                    .modifier(CustomTextStyle(
                        fontName: "GraphikTrial-Light",
                        fontSize: 14,
                        weight: .regular,
                        lineSpacing: 21.1,
                        kerning: 0.03,
                        align: .leading))
                    .foregroundColor(Color(UIColor(red: 131/255, green: 117/255, blue: 117/255, alpha: 1)))
                Text("Cost of booking")
                    .modifier(CustomTextStyle(
                        fontName: "GraphikTrial-Light",
                        fontSize: 14,
                        weight: .regular,
                        lineSpacing: 21.1,
                        kerning: 0.03,
                        align: .leading))
                    .foregroundColor(Color(UIColor(red: 131/255, green: 117/255, blue: 117/255, alpha: 1)))
                Text("Payment methods")
                    .modifier(CustomTextStyle(
                        fontName: "GraphikTrial-Light",
                        fontSize: 14,
                        weight: .regular,
                        lineSpacing: 21.1,
                        kerning: 0.03,
                        align: .leading))
                    .foregroundColor(Color(UIColor(red: 131/255, green: 117/255, blue: 117/255, alpha: 1)))
                Text("+46 8 4114711")
                    .modifier(CustomTextStyle(
                        fontName: "GraphikTrial-Bold",
                        fontSize: 16,
                        weight: .medium,
                        lineSpacing: 8.6,
                        kerning: 0.03,
                        align: .leading))
                    .foregroundColor(Color(UIColor(red: 0.3764705956, green: 0.3803921639, blue: 0.3882353008, alpha: 1)))
                Text("Practitioner")
                    .modifier(CustomTextStyle(
                        fontName: "GraphikTrial-Light",
                        fontSize: 14,
                        weight: .regular,
                        lineSpacing: 21.1,
                        kerning: 0.03,
                        align: .leading))
                    .foregroundColor(Color(UIColor(red: 131/255, green: 117/255, blue: 117/255, alpha: 1)))
            }
            Spacer()
            VStack(alignment: .leading, spacing: 18){
                Text("Clear")
                    .modifier(CustomTextStyle(
                        fontName: "GraphikTrial-Light",
                        fontSize: 14,
                        weight: .regular,
                        lineSpacing: 21.1,
                        kerning: 0.03,
                        align: .leading))
                    .foregroundColor(Color(UIColor(red: 131/255, green: 117/255, blue: 117/255, alpha: 1)))
                VStack(alignment: .leading) {
                    Text("Wed 3 Dec 2016")
                        .modifier(CustomTextStyle(
                            fontName: "GraphikTrial-Bold",
                            fontSize: 16,
                            weight: .medium,
                            lineSpacing: 8.6,
                            kerning: 0.03,
                            align: .leading))
                    .foregroundColor(Color(UIColor(red: 131/255, green: 117/255, blue: 117/255, alpha: 1)))
                    Text("At 10.40")
                        .modifier(CustomTextStyle(
                            fontName: "GraphikTrial-Bold",
                            fontSize: 16,
                            weight: .medium,
                            lineSpacing: 8.6,
                            kerning: 0.03,
                            align: .leading))
                    .foregroundColor(Color(UIColor(red: 131/255, green: 117/255, blue: 117/255, alpha: 1)))
                }
                Text("BA app")
                    .modifier(CustomTextStyle(
                        fontName: "GraphikTrial-Light",
                        fontSize: 14,
                        weight: .regular,
                        lineSpacing: 21.1,
                        kerning: 0.03,
                        align: .leading))
                    .foregroundColor(Color(UIColor(red: 131/255, green: 117/255, blue: 117/255, alpha: 1)))
                Text("SEK 550")
                    .modifier(CustomTextStyle(
                        fontName: "GraphikTrial-Bold",
                        fontSize: 16,
                        weight: .medium,
                        lineSpacing: 8.6,
                        kerning: 0.03,
                        align: .leading))
                    .foregroundColor(Color(UIColor(red: 131/255, green: 117/255, blue: 117/255, alpha: 1)))
                Text("Cash payment")
                    .modifier(CustomTextStyle(
                        fontName: "GraphikTrial-Bold",
                        fontSize: 16,
                        weight: .medium,
                        lineSpacing: 8.6,
                        kerning: 0.03,
                        align: .leading))
                    .foregroundColor(Color(UIColor(red: 131/255, green: 117/255, blue: 117/255, alpha: 1)))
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
                        .modifier(CustomTextStyle(
                            fontName: "GraphikTrial-Bold",
                            fontSize: 16,
                            weight: .medium,
                            lineSpacing: 8.6,
                            kerning: 0.03,
                            align: .leading))
                        .foregroundColor(Color(UIColor(red: 131/255, green: 117/255, blue: 117/255, alpha: 1)))
                    Image(systemName: "chevron.forward")
                        .frame(width: 20, height: 15)
                }
            }
            Spacer().frame(width: 10)
        }
        .padding(.horizontal, 30)
    }
}
