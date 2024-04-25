//
//  LoginVerifyCode.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-18.
//

import SwiftUI

struct LoginVerifyCode: View {
    @State private var textFields: [String] = Array(repeating: "", count: 6)
    var body: some View {
        ZStack{
            VStack{
                NavBarView(title: LocalizationKeys.loginIn.localized())
                Spacer().frame(height: 110)
                VStack(alignment: .center){
                    Text(LocalizationKeys.codeSent.localized())
                        .customText(fontName: .thin, fontSize: 14, alignment: .center)
                        .foregroundColor(.customGrayTextColor)
                    Spacer()
                    HStack {
                        ForEach(0..<6, id: \.self) { index in
                            VStack{
                                TextField("",
                                          text: $textFields[index],
                                          prompt: Text("")
                                    .foregroundColor(.customNormalGrayColor)
                                )
                                HorizontalLine(height: 2, width: 41)
                            }
                        }
                    }
                    .padding(.horizontal, 30)
                    Spacer()
                    NavigationLink(destination: TermsOfUse()){
                        ButtonView(buttonName: LocalizationKeys.signIn.localized(), color: .black){
                        }
                    }
                    NavigationLink(destination: CreateAccount()){
                        ButtonView(buttonName: LocalizationKeys.createAccount.localized(), color: .black){
                        }
                    }
                }
                .padding(.horizontal, 33)
                Spacer().frame(height: 35)
            }
            .navigationBarHidden(true)
        }
    }
}

struct LoginVerifyCode_Previews: PreviewProvider {
    static var previews: some View {
        LoginVerifyCode()
    }
}
