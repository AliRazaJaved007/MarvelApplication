//
//  VerifyCode.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-18.
//

import SwiftUI

struct VerifyCode: View {
    var body: some View {
        ZStack{
            VStack{
                NavBarView(title: LocalizationKeys.createAccount.localized())
                Spacer().frame(height: 110)
                VStack(alignment: .center){
                    Text(LocalizationKeys.codeSent.localized())
                        .customText(fontName: .thin , fontSize: 14, alignment: .center)
                        .foregroundColor(.customGrayTextColor)
                    Spacer()
                    NavigationLink(destination: ConfirmMessage()){
                        ButtonView(buttonName: LocalizationKeys.verifyNumberButton.localized(), color: .black) {
                        }
                    }
                    NavigationLink(destination: VerifyCode()){
                        ButtonView(buttonName: LocalizationKeys.sendNewCodeButton.localized(), color: .customNormalGrayColor) {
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

struct VerifyCode_Previews: PreviewProvider {
    static var previews: some View {
        VerifyCode()
    }
}
