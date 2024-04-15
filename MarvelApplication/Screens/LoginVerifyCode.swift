//
//  LoginVerifyCode.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-04.
//

import SwiftUI

struct LoginVerifyCode: View {
    @State private var textFields: [String] = Array(repeating: "", count: 6)
    var body: some View {
        ZStack{
            VStack{
                NavBarView(title: "LOGIN")
                Spacer().frame(height: 110)
                VStack(alignment: .center){
                    Text("A NEW CODE HAS BEEN SENT VIA SMS!")
                        .customText(fontName: "Graphik-Thin-Trial", fontSize: 14, alignment: .center)
                        .foregroundColor(Color.customGrayTextColor)
                    Spacer()
                    HStack {
                        ForEach(0..<6, id: \.self) { index in
                            VStack{
                                TextField("",
                                          text: $textFields[index],
                                          prompt: Text("")
                                    .foregroundColor(Color.customNormalGrayColor)
                                )
                                Rectangle()
                                    .frame(width: 41, height: 2)
                                    .foregroundColor(Color.gray)
                            }
                        }
                    }
                    .padding(.horizontal, 30)
                    Spacer()
                    ButtonView(buttonName: "SIGN IN", color: .black){
                    }
                    ButtonView(buttonName: "CREATE ACCOUNT", color: .black){
                    }
                }
                .padding(.horizontal, 33)
                Spacer().frame(height: 35)
            }
        }
    }
}

struct LoginVerifyCode_Previews: PreviewProvider {
    static var previews: some View {
        LoginVerifyCode()
    }
}
