//
//  SignIn.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-04.
//

import SwiftUI

struct SignIn: View {
    @State private var email: String = ""
    @State private var password = ""
    var body: some View {
        ZStack{
            VStack{
                NavBarView(title: "CREATE ACCOUNT")
                Spacer().frame(height: 150)
                VStack(alignment: .center){
                    VStack(spacing: 30){
                        TextField("", text: $email,
                                  prompt: Text("E-MAIL")
                                        .font(.system(size: 18))
                                        .foregroundColor(Color.customGrayTextColor)
                            )
                            .textFieldStyle(CustomlyTextFieldStyle())
                            .frame(height: 20)
                            .padding()
                            .background(Color.customTextFieldColor
                                )
                        
                        TextField("", text: $password,
                                  prompt: Text("PASSWORD")
                                        .font(.system(size: 18))
                                        .foregroundColor(Color.customGrayTextColor)
                            )
                            .textFieldStyle(CustomlyTextFieldStyle())
                            .frame(height: 20)
                            .padding()
                            .background(Color.customTextFieldColor
                                )
                    }
                    .padding(.horizontal, 15)
                    Spacer()
                    ButtonView(buttonName: "FORGOT PASSWORD", color: .black){
                    }
                    ButtonView(buttonName: "SIGN IN", color: .customNormalGrayColor){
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

struct CustomlyTextFieldStyle: TextFieldStyle {
    func _body(configuration: TextField<_Label>) -> some View {
        configuration
            .font(.custom("GraphikTrial-Regular", size: 24))
            .cornerRadius(8)
    }
}
