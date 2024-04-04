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
                                        .foregroundColor(Color(red: 79/255, green: 74/255, blue: 74/255))
                            )
                            .textFieldStyle(CustomlyTextFieldStyle())
                            .frame(height: 20)
                            .padding()
                            .background(Color(red: 247/255, green: 247/255, blue: 247/255)
                                )
                        
                        TextField("", text: $password,
                                  prompt: Text("PASSWORD")
                                        .font(.system(size: 18))
                                        .foregroundColor(Color(red: 79/255, green: 74/255, blue: 74/255))
                            )
                            .textFieldStyle(CustomlyTextFieldStyle())
                            .frame(height: 20)
                            .padding()
                            .background(Color(red: 247/255, green: 247/255, blue: 247/255)
                                )
                    }
                    .padding(.horizontal, 15)
                    Spacer()
                    Button {
                    } label: {
                        ButtonView(buttonName: "FORGOT PASSWORD", color: .black)
                    }
                    Button {
                    } label: {
                        ButtonView(buttonName: "SIGN IN", color: Color(red: 98/255, green: 98/255, blue: 98/255))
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
