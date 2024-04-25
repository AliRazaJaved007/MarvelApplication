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
                NavBarView(title: LocalizationKeys.myPages.localized())
                HeaderView()
                Spacer().frame(height: 80)
                Text(LocalizationKeys.myCredits.localized())
                    .customText(fontName: .semibold, fontSize: 15, fontWeight: .semibold, leftPadding: 25)
                Spacer().frame(height: 20)
                MyCreditBodyView()
                Spacer()
            }
            .navigationBarHidden(true)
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
        CreditData(title: LocalizationKeys.sumTotal.localized(), value: "2400 " + LocalizationKeys.sek.localized()),
        CreditData(title: LocalizationKeys.receivedBySumma.localized(), value: "Maria\n1200 " + LocalizationKeys.sek.localized()),
        CreditData(title: LocalizationKeys.receivedBySumma.localized(), value: "Maria\n1200 " + LocalizationKeys.sek.localized())
    ]
    
    var body: some View {
        ForEach(data) { creditData in
            HStack(spacing: 20) {
                Text(creditData.title)
                    .customText(fontName: .light, fontSize: 16, fontWeight: .regular, leftPadding: 25)
                    .foregroundColor(.customNormalGrayColor)
                Spacer()
                VStack(alignment: .leading){
                    Text(creditData.value)
                        .customText(fontName: .light, fontSize: 16, fontWeight: .regular, leftPadding: 25)
                        .foregroundColor(.customNormalGrayColor)
                }
                .frame(height: 65)
                .padding(.trailing, 20)
            }
            DullSeparator(opacity: Double(data.count - data.firstIndex(where: { $0.id == creditData.id })!) / Double(data.count))
        }
    }
}
