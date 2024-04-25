//
//  CuttingColoring.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-04.
//

import SwiftUI

struct CuttingColoring: View {
    @State private var title = LocalizationKeys.cuttingColoringTitle.localized()
    @State private var subTitle = LocalizationKeys.cuttingColoringSubtitle.localized()
    @State private var code = LocalizationKeys.cuttingColoringCode.localized()
    @State private var address = LocalizationKeys.cuttingColoringAddress.localized()
    var body: some View {
        VStack{
            NavBarView(title: LocalizationKeys.myPages.localized())
            HeaderView()
            Spacer().frame(height: 20)
            HStack {
                Spacer()
                Text("2700 " + LocalizationKeys.sek.localized())
                    .customText(fontName: .light, fontSize: 12, fontWeight: .regular)
                    .foregroundColor(.customLightGrayColor)
            }
            .padding(.trailing, 35)
            MiddleBodyView(title: title, subTitle: subTitle, code: code, address: address)
            Spacer().frame(height: 50)
            BottomBodyView()
            Spacer().frame(height: 100)
            Spacer()
        }
        .navigationBarHidden(true)
    }
}

struct CuttingColoring_Previews: PreviewProvider {
    static var previews: some View {
        CuttingColoring()
    }
}
