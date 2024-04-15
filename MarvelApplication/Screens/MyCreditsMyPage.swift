//
//  MyCreditsMyPage.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-04.
//

import SwiftUI

struct MyCreditsMyPage: View {
    var body: some View {
        ZStack{
            BackgroundView(startColor: Color(red: 146/255, green: 146/255, blue: 146/255), endColor: Color(red: 230/255, green: 230/255, blue: 230/255))
            VStack(alignment: .leading){
                NavBarView(title: "MY PAGES")
                HeaderView()
                Spacer().frame(height: 80)
                Text("MY CREDITS")
                    .customText(fontName: "GraphikTrial-Semibold", fontSize: 15, fontWeight: .semibold)
                    .padding(.leading, 30)
                Spacer().frame(height: 20)
                MyCreditBodyView()
                Spacer()
            }
        }
    }
}

struct MyCreditsMyPage_Previews: PreviewProvider {
    static var previews: some View {
        MyCreditsMyPage()
    }
}

struct MyCreditBodyView: View {
    struct CreditData: Identifiable {
        let id = UUID()
        let title: String
        let value: String
    }
    
    let data: [CreditData] = [
        CreditData(title: "SUM TOTAL", value: "2400 SEK"),
        CreditData(title: "Received by\nSumma", value: "Maria\n1200 SEK"),
        CreditData(title: "Received by\nSumma", value: "Maria\n1200 SEK")
    ]
    
    var body: some View {
        ForEach(data) { creditData in
            HStack(spacing: 20) {
                Text(creditData.title)
                    .customText(fontName: "GraphikTrial-Light", fontSize: 16, fontWeight: .regular)
                    .foregroundColor(Color.customNormalGrayColor)
                    .padding(.leading, 25)
                Spacer()
                VStack(alignment: .leading){
                    Text(creditData.value)
                        .customText(fontName: "GraphikTrial-Light", fontSize: 16, fontWeight: .regular)
                        .foregroundColor(Color.customNormalGrayColor)
                        .padding(.trailing, 25)
                }
                .frame(height: 65)
            }
            
            DullSeparator(opacity: Double(data.count - data.firstIndex(where: { $0.id == creditData.id })!) / Double(data.count))
        }
    }
}
