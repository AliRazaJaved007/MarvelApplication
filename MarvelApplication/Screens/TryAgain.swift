//
//  TryAgain.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-18.
//

import SwiftUI

struct TryAgain: View {
    var body: some View {
        ZStack{
            VStack{
                NavBarView(title: LocalizationKeys.verifyAccountTitle.localized())
                Spacer().frame(height: 110)
                VStack(alignment: .center){
                    Text(LocalizationKeys.confirmationMessage.localized())
                        .customText(fontName: .thin, fontSize: 14)
                        .foregroundColor(.customGrayTextColor)
                    Spacer()
                    NavigationLink(destination: SignIn()){
                        ButtonView(buttonName: LocalizationKeys.tryAgainButton, color: .customNormalGrayColor) {
                        }
                    }
                }
                .padding(.horizontal, 33)
                Spacer().frame(height: 50)
            }
            .navigationBarHidden(true)
        }
    }
}

struct TryAgain_Previews: PreviewProvider {
    static var previews: some View {
        TryAgain()
    }
}
