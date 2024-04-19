//
//  LoginScreen.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-18.
//

import SwiftUI

struct LoginScreen: View {
    public var data = [LocalizationKeys.emailCapital.localized(),
                       LocalizationKeys.password.localized()]
    var body: some View {
        ZStack{
            VStack{
                NavBarView(title: LocalizationKeys.loginIn.localized())
                Spacer()
                SevenFourTextFieldView( place: data, count: 2)
                HStack{
                    Spacer()
                    Text( LocalizationKeys.forgetPassword.localized() + "?")
                        .customText(fontName: .thin, fontSize: 16, alignment: .trailing)
                        .foregroundColor(.customGrayColor)
                }
                Spacer()
                ButtonView(buttonName: LocalizationKeys.signIn.localized(), color: .black){
                }
                ButtonView(buttonName: LocalizationKeys.createAccount.localized(), color: .black){
                }
                Spacer().frame(height: 35)
            }
            .padding(.horizontal, 33)
            
        }
    }
}

struct LoginScreen_Previews: PreviewProvider {
    static var previews: some View {
        LoginScreen()
    }
}
