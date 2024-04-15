//
//  SumTotal2.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-04.
//

import SwiftUI

struct SumTotal2: View {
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

struct SumTotal2_Previews: PreviewProvider {
    static var previews: some View {
        SumTotal2()
    }
}
