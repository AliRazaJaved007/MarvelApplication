//
//  VerifyAccount.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-18.
//

import SwiftUI

struct VerifyAccount: View {
    var body: some View {
        ZStack{
            VStack{
                NavBarView(title: LocalizationKeys.verifyAccountTitle.localized())
                Spacer().frame(height: 110)
                VStack(alignment: .center){
                    Text(LocalizationKeys.enterNumberCode.localized())
                        .customText(fontName: .thin, fontSize: 14, alignment: .center)
                        .foregroundColor(.customGrayTextColor)
                    Spacer()
                    NavigationLink(destination: TryAgain()){
                        ButtonView(buttonName: LocalizationKeys.verifyNumberButton.localized(), color: .black){
                        }
                    }
                    NavigationLink(destination: VerifyCode()){
                        ButtonView(buttonName: LocalizationKeys.sendNewCodeButton.localized(), color: .customNormalGrayColor){
                        }
                    }
                }
                .padding(.horizontal, 33)
                Spacer().frame(height: 20)
            }
            .navigationBarHidden(true)
        }
    }
}

struct VerifyAccount_Previews: PreviewProvider {
    static var previews: some View {
        VerifyAccount()
    }
}
