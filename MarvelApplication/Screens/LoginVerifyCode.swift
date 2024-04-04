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
                        .modifier(CustomTextStyle(
                            fontName: "Graphik-Thin-Trial",
                            fontSize: 14,
                            weight: .regular,
                            lineSpacing: (17.95 - 14),
                            kerning: -0.05,
                            align: .center))
                        .foregroundColor(Color(red: 79/255, green: 74/255, blue: 74/255))
                    Spacer()
                    HStack {
                        ForEach(0..<6, id: \.self) { index in
                            VStack{
                                TextField("",
                                          text: $textFields[index],
                                          prompt: Text("")
                                    .foregroundColor(Color(UIColor(red: 109/255, green: 110/255, blue: 112/255, alpha: 1)))
                                )
                                Rectangle()
                                    .frame(width: 41, height: 2)
                                    .foregroundColor(Color.gray)
                            }
                        }
                    }
                    .padding(.horizontal, 30)
                    Spacer()
                    Button {
                    } label: {
                        ButtonView(buttonName: "SIGN IN", color: .black)
                    }
                    Spacer().frame(height: 30)
                    Button {
                    } label: {
                        ButtonView(buttonName: "CREATE ACCOUNT", color: .black)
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

struct ButtonView: View {
    var buttonName: String
    var color: Color
    var body: some View {
        Text(buttonName)
            .font(.system(size: 20, weight: .medium, design: .default))
            .foregroundColor(.white)
            .frame(width: 330, height: 70)
            .background(color)
    }
}
