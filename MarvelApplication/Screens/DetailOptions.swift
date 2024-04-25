//
//  DetailOptions.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-04.
//

import SwiftUI

struct DetailOptions: View {
    let title = [
        LocalizationKeys.howItWorks.localized(),
        LocalizationKeys.customerService.localized(),
        LocalizationKeys.newsletter.localized(),
        LocalizationKeys.blog.localized(),
        LocalizationKeys.tellAFriend.localized(),
        LocalizationKeys.followUs.localized(),
        LocalizationKeys.terms.localized(),
        LocalizationKeys.commonQuestions.localized(),
        LocalizationKeys.giveAwayGiftCards.localized(),
        LocalizationKeys.chooseStyleFinder.localized(),
        LocalizationKeys.changeCity.localized()
    ]
    var body: some View {
        GeometryReader { geometry in
            VStack(spacing: 0) {
                NavBarView(title: LocalizationKeys.myPages.localized())
                Spacer().frame(height: 10)
                HeaderView()
                Spacer().frame(height: 25)
                BodyListView(title: title, spacing: 35)
                Spacer()
            }
            .navigationBarHidden(true)
        }
    }
}

struct DetailOptions_Previews: PreviewProvider {
    static var previews: some View {
        DetailOptions()
    }
}

struct BodyListView: View {
    let title: [ String]
    let spacing: CGFloat
    var body: some View {
        VStack(alignment: .leading){
            ForEach(title, id: \.self) {index in
                HStack{
                    Text(index)
                        .customText(fontName: .light, fontSize: 18, leftPadding: 33)
                        .foregroundColor(.black)
                    if index == LocalizationKeys.saveAsDefault.localized() {
                        Spacer()
                        Image(systemName: "checkmark")
                            .propIcons(width: 24, height: 24)
                            .padding(.trailing, 40)
                    } else {
                        Spacer()
                        Image(systemName: "chevron.forward")
                            .padding(.trailing, 40)
                    }
                }
                Spacer().frame(height: spacing)
            }
        }
    }
}
