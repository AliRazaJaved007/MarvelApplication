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
                        .customText(fontName: "Graphik-Thin-Trial", fontSize: 14, alignment: .center)
                        .foregroundColor(Color.customGrayTextColor)
                    Spacer()
                    ButtonView(buttonName: "VERIFY MY NUMBER", color: .black) {
                    }
                    ButtonView(buttonName: "SEND NEW CODE", color: .customNormalGrayColor) {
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
