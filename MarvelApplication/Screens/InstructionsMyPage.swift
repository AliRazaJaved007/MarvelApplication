//
//  InstructionsMyPage.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-04.
//

import SwiftUI

struct InstructionsMyPage: View {
    @State private var data = textDataFiveSix
    var body: some View {
        ZStack{
            VStack(alignment: .leading){
                NavBarView(title: "MY PAGES")
                HeaderView()
                Spacer().frame(height: 25)
                VStack{
                    CrossButtonView()
                    TitleTextView(title: "WHY TELL ME MORE ABOUT YOURSELF?")
                    TextDataView(data: data, align: .center)
                }
                Spacer()
                BottomButtonsView()
            }
        }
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
                .customText(fontName: "GraphikTrial-Semibold", fontSize: 14, fontWeight: .medium)
                .foregroundColor(Color.customDarkGrayColor)
                .lineLimit(nil)
        }
        .padding(.horizontal, 33)
    }
}
