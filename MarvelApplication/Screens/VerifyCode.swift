//
//  VerifyCode.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-04.
//

import SwiftUI

struct VerifyCode: View {
    var body: some View {
        ZStack{
            VStack{
                NavBarView(title: "CREATE ACCOUNT")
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
                    Button {
                    } label: {
                        ButtonView(buttonName: "VERIFY MY NUMBER", color: .black)
                    }
                    Button {
                    } label: {
                        ButtonView(buttonName: "SEND NEW CODE", color: Color(red: 98/255, green: 98/255, blue: 98/255))
                    }
                }
                .padding(.horizontal, 33)
                Spacer().frame(height: 20)
            }
        }
    }
}

struct VerifyCode_Previews: PreviewProvider {
    static var previews: some View {
        VerifyCode()
    }
}
