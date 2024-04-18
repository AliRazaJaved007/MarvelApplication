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
            BackgroundView(startColor: .customBGTopColor, endColor: .customBGBottomColor)
            VStack(alignment: .leading){
                NavBarView(title: "MY PAGES")
                HeaderView()
                Spacer().frame(height: 80)
                Text("MY CREDITS")
                    .customText(fontName: .semibold, fontSize: 15, fontWeight: .semibold, leadingPadding: 25)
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
                    .customText(fontName: .light, fontSize: 16, fontWeight: .regular, leadingPadding: 25)
                    .foregroundColor(.customNormalGrayColor)
                Spacer()
                VStack(alignment: .leading){
                    Text(creditData.value)
                        .customText(fontName: .light, fontSize: 16, fontWeight: .regular, leadingPadding: 25)
                        .foregroundColor(.customNormalGrayColor)
                }
                .frame(height: 65)
            }
            
            DullSeparator(opacity: Double(data.count - data.firstIndex(where: { $0.id == creditData.id })!) / Double(data.count))
        }
    }
}
