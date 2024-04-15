//
//  LoginScreen.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-04.
//

import SwiftUI

struct LoginScreen: View {
    public var data = ["E-MAIL", "PASSWORD"]
    var body: some View {
        ZStack{
            VStack{
                NavBarView(title: "LOGIN")
                Spacer()
                SevenFourTextFieldView( place: data, count: 2)
                HStack{
                    Spacer()
                    Text("Forgot password?")
                        .customText(fontName: "GraphikTrial-Thin", fontSize: 16, alignment: .trailing)
                        .foregroundColor(Color.customGrayColor)
                }
                Spacer()
                ButtonView(buttonName: "SIGN IN", color: .black){
                }
                ButtonView(buttonName: "CREATE ACCOUNT", color: .black){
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
