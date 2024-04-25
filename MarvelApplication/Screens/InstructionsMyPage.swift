//
//  InstructionsMyPage.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-04.
//

import SwiftUI

struct InstructionsMyPage: View {
    @State private var data = LocalizationKeys.description.localized()
    var body: some View {
        ZStack{
            VStack(alignment: .leading){
                NavBarView(title: LocalizationKeys.myPages.localized())
                HeaderView()
                Spacer().frame(height: 25)
                VStack{
                    CrossButtonView()
                    TitleTextView(title: LocalizationKeys.title.localized())
                    TextDataView(data: data, align: .center)
                }
                Spacer()
                BottomButtonsView()
            }
        }
        .navigationBarHidden(true)
        CustomTabbarView()
    }
}

struct InstructionsMyPage_Previews: PreviewProvider {
    static var previews: some View {
        InstructionsMyPage()
    }
}

struct TitleTextView: View {
    let title: String
    var body: some View {
        VStack(alignment: .center) {
            Text(title)
                .customText(fontName: .semibold, fontSize: 14, fontWeight: .medium)
                .foregroundColor(.customDarkGrayColor)
        }
        .padding(.horizontal, 33)
    }
}
