//
//  ConfirmMessage.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-18.
//

import SwiftUI

struct ConfirmMessage: View {
    var body: some View {
        ZStack{
            VStack{
                NavBarView(title: LocalizationKeys.createAccount.localized())
                Spacer().frame(height: 110)
                VStack(alignment: .center){
                    Text(LocalizationKeys.numberConfirmation.localized())
                        .customText(fontName: .thin , fontSize: 14, alignment: .center)
                        .foregroundColor(.customGrayTextColor)
                    Spacer()
                    NavigationLink(destination: SignIn()){
                        ButtonView(buttonName: LocalizationKeys.okButton.localized(), color: .black){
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

struct ConfirmMessage_Previews: PreviewProvider {
    static var previews: some View {
        ConfirmMessage()
    }
}
