//
//  MakeBooking.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-04.
//

import SwiftUI

struct MakeBooking: View {
    let arrayOfArrays: [[String]] = [["Cutting & Dyeing", "1290 SEK" ],
    ["Olaplex", "790 SEK"]]
    let arrayOfArrays2: [[String]] = [["Date", "15/11/2018" ],
    ["Time:", "11.40-14.20"], ["You meet:", "David" ]]
    var body: some View {
        ZStack{
            VStack(alignment: .leading){
                NavBarView(title: "MAKE A BOOKING")
                Spacer().frame(height: 80)
                TitleBodyView()
                VStack(alignment: .leading){
                    Spacer().frame(height: 40)
                    BodyOneView()
                    Spacer().frame(height: 13)
                    BodyTwoView()
                }
                Spacer().frame(height: 20)
                BodyThreeView()
                Spacer().frame(height: 10)
                VStack(alignment: .center) {
                    Text("THE LAST STEP. PRESS THE BUTTON TO COMPLETE YOUR BOOKING.")
                        .modifier(CustomTextStyle(
                            fontName: "GraphikTrial-Bold",
                            fontSize: 15,
                            weight: .medium,
                            lineSpacing: 8.6,
                            kerning: 0.03,
                            align: .center))
                    .foregroundColor(Color(red: 142/255, green: 134/255, blue: 134/255))
                }
                .padding(.horizontal, 33)
                Spacer()
            }
            .padding(.horizontal, 15)
        }
    }
}

struct MakeBooking_Previews: PreviewProvider {
    static var previews: some View {
        MakeBooking()
    }
}

struct TitleBodyView: View {
    var body: some View {
        HStack {
            Spacer()
            VStack(alignment: .center){
                Text("REVIEW YOUR BOOKING")
                    .font(.custom("GraphikTrial-Semibold", size: 17))
                Rectangle()
                    .frame(width: 200, height: 2)
                    .foregroundColor(Color.black)
            }
            
            Spacer()
            Image(systemName: "lock")
                .resizable()
                .frame(width: 20, height: 24)
                .foregroundColor(.gray)
        }
    }
}

struct BodyOneView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 8){
            Text("BEYOND STHLM")
                .modifier(CustomTextStyle(
                    fontName: "GraphikTrial-Bold",
                    fontSize: 15,
                    weight: .medium,
                    lineSpacing: 20,
                    kerning: 0.02,
                    align: .leading))
                .foregroundColor(Color(red: 121/255, green: 119/255, blue: 119/255))
            Text("Riddargatan 10, 114 35 Stockholm")
                .modifier(CustomTextStyle(
                    fontName: "GraphikTrial-Bold",
                    fontSize: 15,
                    weight: .medium,
                    lineSpacing: 8.6,
                    kerning: 0.03,
                    align: .leading))
                .foregroundColor(Color(red: 142/255, green: 134/255, blue: 134/255))
        }
    }
}
struct BodyTwoView: View {
    let arrayOfArrays: [[String]] = [["Cutting & Dyeing", "1290 SEK" ],
    ["Olaplex", "790 SEK"]]
    let arrayOfArrays2: [[String]] = [["Date", "15/11/2018" ],
    ["Time:", "11.40-14.20"], ["You meet:", "David" ]]
    var body: some View {
        VStack{
            ForEach(arrayOfArrays.indices, id: \.self) { index in
                VStack(alignment: .leading, spacing: 8){
                    Text(arrayOfArrays[index][0])
                        .modifier(CustomTextStyle(
                            fontName: "GraphikTrial-Bold",
                            fontSize: 15,
                            weight: .medium,
                            lineSpacing: 8.6,
                            kerning: 0.03,
                            align: .leading))
                        .foregroundColor(Color(red: 142/255, green: 134/255, blue: 134/255))
                    HStack{
                        Text("from")
                            .modifier(CustomTextStyle(
                                fontName: "GraphikTrial-Bold",
                                fontSize: 15,
                                weight: .medium,
                                lineSpacing: 8.6,
                                kerning: 0.03,
                                align: .leading))
                            .foregroundColor(Color(red: 142/255, green: 134/255, blue: 134/255))
                        Spacer()
                        Text(arrayOfArrays[index][1])
                            .modifier(CustomTextStyle(
                                fontName: "GraphikTrial-Bold",
                                fontSize: 15,
                                weight: .medium,
                                lineSpacing: 8.6,
                                kerning: 0.03,
                                align: .leading))
                            .foregroundColor(Color(red: 142/255, green: 134/255, blue: 134/255))
                    }
                    
                }
                Spacer().frame(height: 8)
            }
            Spacer().frame(height: 20)
            VStack{
                ForEach(arrayOfArrays2.indices, id: \.self) { index in
                    VStack(alignment: .leading, spacing: 2){
                        HStack{
                            Text(arrayOfArrays2[index][0])
                                .modifier(CustomTextStyle(
                                    fontName: "GraphikTrial-Bold",
                                    fontSize: 15,
                                    weight: .medium,
                                    lineSpacing: 8.6,
                                    kerning: 0.03,
                                    align: .leading))
                                .foregroundColor(Color(red: 142/255, green: 134/255, blue: 134/255))
                            Spacer()
                            Text(arrayOfArrays2[index][1])
                                .modifier(CustomTextStyle(
                                    fontName: "GraphikTrial-Bold",
                                    fontSize: 15,
                                    weight: .medium,
                                    lineSpacing: 8.6,
                                    kerning: 0.03,
                                    align: .leading))
                                .foregroundColor(Color(red: 142/255, green: 134/255, blue: 134/255))
                            
                        }
                        Spacer().frame(height: 8)
                    }
                }
            }
        }
    }
}

struct BodyThreeView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 2){
            Divider()
            Spacer().frame(height: 20)
            VStack {
                HStack{
                    Text("TOTAL FROM")
                        .modifier(CustomTextStyle(
                            fontName: "GraphikTrial-Bold",
                            fontSize: 15,
                            weight: .medium,
                            lineSpacing: 8.6,
                            kerning: 0.03,
                            align: .leading))
                        .foregroundColor(Color(red: 142/255, green: 134/255, blue: 134/255))
                    Spacer()
                    Text("2080 SEK")
                        .modifier(CustomTextStyle(
                            fontName: "GraphikTrial-Bold",
                            fontSize: 15,
                            weight: .medium,
                            lineSpacing: 8.6,
                            kerning: 0.03,
                            align: .leading))
                        .foregroundColor(Color(red: 142/255, green: 134/255, blue: 134/255))
                    
                }
            }
            Spacer().frame(height: 20)
            Divider()
            Spacer().frame(height: 8)
            VStack {
                HStack{
                    Text("PAY ON SITE")
                        .modifier(CustomTextStyle(
                            fontName: "GraphikTrial-Bold",
                            fontSize: 15,
                            weight: .medium,
                            lineSpacing: 8.6,
                            kerning: 0.03,
                            align: .leading))
                        .foregroundColor(Color(red: 142/255, green: 134/255, blue: 134/255))
                    Spacer()
                    Image(systemName: "moonphase.full.moon.inverse")
                        .resizable()
                        .frame(width: 14, height: 14)
                        .padding(.all, 10)
                    
                }
            }
            Spacer().frame(height: 8)
            Divider()
            HStack{
                Text("Accept terms")
                    .modifier(CustomTextStyle(
                        fontName: "GraphikTrial-Bold",
                        fontSize: 15,
                        weight: .medium,
                        lineSpacing: 8.6,
                        kerning: 0.03,
                        align: .leading))
                    .foregroundColor(Color(red: 142/255, green: 134/255, blue: 134/255))
                Spacer()
                Image(systemName: "checkmark.square")
                    .resizable()
                    .frame(width: 24, height: 24)
                    .padding(.all, 10)
            }
        }
    }
}
