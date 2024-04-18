//
//  GiftCardCodePaymentInstructions.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-18.
//

import SwiftUI

struct GiftCardCodePaymentInstructions: View {
    @State private var data = textDataFourSix
    var body: some View {
        ZStack{
            VStack(alignment: .leading){
                NavBarView(title: "MY PAGES")
                HeaderView()
                Spacer().frame(height: 15)
                myGiftCardBodyView()
                Divider()
                Spacer().frame(height: 50)
                TextDataView(data: data, align: .center)
                Spacer()
                BottomButtonsView()
            }
        }
        CustomTabbarView()
    }
}

struct GiftCardCodePaymentInstructions_Previews: PreviewProvider {
    static var previews: some View {
        GiftCardCodePaymentInstructions()
    }
}
