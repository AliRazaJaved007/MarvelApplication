//
//  MyCreditAddGiftCode.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-04.
//

import SwiftUI

struct MyCreditAddGiftCode: View {
    @State private var text: String = ""
    var body: some View {
        ZStack{
            BackgroundView(startColor: .customBGTopColor, endColor: .customBGBottomColor)
            VStack(alignment: .leading){
                NavBarView(title: LocalizationKeys.myPages.localized())
                HeaderView()
                Spacer().frame(minHeight: 30, maxHeight: 60)
                Text(LocalizationKeys.myCredits.localized())
                    .customText(fontName: .semibold, fontSize: 16, fontWeight: .semibold, leftPadding: 25)
                Spacer().frame(height: 20)
                MyCreditBodyView()
                Spacer().frame(minHeight: 20, maxHeight: 40)
                VStack(alignment: .leading){
                    Text(LocalizationKeys.addGiftCard.localized())
                        .customText(fontName: .light, fontSize: 20, fontWeight: .regular, leftPadding: 30)
                        .foregroundColor(Color.customDarkGrayColor)
                    Spacer().frame(height: 15)
                    Text(LocalizationKeys.giftCode.localized())
                        .customText(fontName: .light, fontSize: 13, fontWeight: .regular, leftPadding: 30)
                        .foregroundColor(Color.customDarkGrayColor)
                    Spacer().frame(height: 20)
                    TextField("", text: $text)
                        .propTextFieldCode()
                    Spacer().frame(height: 16)
                }
                NavigationLink(destination: MyCreditsMyPage()){
                    ButtonView(buttonName: LocalizationKeys.saveButton.localized(), color: .black){
                    }
                    .padding(.leading, 30)
                }
                Spacer()
            }
            .navigationBarHidden(true)
        }
    }
}

struct MyCreditAddGiftCode_Previews: PreviewProvider {
    static var previews: some View {
        MyCreditAddGiftCode()
    }
}

extension TextField {
    func propTextFieldCode() -> some View {
        return self
            .multilineTextAlignment(.center)
            .frame(height: 64)
            .border(Color.gray, width: 3)
            .padding(.horizontal, 30)
    }
}
