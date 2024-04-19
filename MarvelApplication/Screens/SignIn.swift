//
//  SignIn.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-18.
//

import SwiftUI

struct SignIn: View {
    @State private var email: String = ""
    @State private var password = ""
    var body: some View {
        ZStack{
            VStack{
                NavBarView(title: LocalizationKeys.createAccount.localized())
                Spacer().frame(height: 150)
                VStack(alignment: .center){
                    VStack(spacing: 30){
                        TextField("", text: $email, prompt: Text(LocalizationKeys.emailCapital.localized())
                                    .font(.system(size: 18))
                                    .foregroundColor(.customGrayTextColor)
                                )
                                .customTextFieldStyle()
                        TextField("", text: $email, prompt: Text(LocalizationKeys.password.localized())
                                    .font(.system(size: 18))
                                    .foregroundColor(.customGrayTextColor)
                                )
                                .customTextFieldStyle()
                    }
                    .padding(.horizontal, 15)
                    Spacer()
                    ButtonView(buttonName: LocalizationKeys.forgetPassword.localized(), color: .black){
                    }
                    ButtonView(buttonName: LocalizationKeys.signIn.localized(), color: .customNormalGrayColor){
                    }
                }
                .padding(.horizontal, 33)
                Spacer().frame(height: 20)
            }
        }
    }
}

struct SignIn_Previews: PreviewProvider {
    static var previews: some View {
        SignIn()
    }
}

extension TextField where Label == Text {
    func customTextFieldStyle() -> some View {
        self.textFieldStyle(CustomTextField())
    }
}

struct CustomTextField: TextFieldStyle {
    func _body(configuration: TextField<_Label>) -> some View {
        configuration
            .font(.custom("GraphikTrial-Regular", size: 24))
            .cornerRadius(8)
            .padding()
            .frame(height: 50)
            .background(Color.customTextFieldColor)
    }
}
