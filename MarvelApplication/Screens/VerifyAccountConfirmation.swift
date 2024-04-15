//
//  VerifyAccountConfirmation.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-04.
//

import SwiftUI

struct VerifyAccountConfirmation: View {
    var body: some View {
        ZStack{
            VStack{
                NavBarView(title: "VERIFY ACCOUNT")
                Spacer().frame(height: 110)
                VStack(alignment: .center){
                    Text("YOUR EMAIL ADDRESS HAS BEEN VERIFIED AND YOUR ACCOUNT IS NOW CONFIRMED!")
                        .customText(fontName: "Graphik-Thin-Trial", fontSize: 14, alignment: .center)
                        .foregroundColor(Color.customGrayTextColor)
                    Spacer().frame(height: 130)
                    Text("WELCOME TO STYLEFINDR! THANKS!")
                        .customText(fontName: "Graphik-Thin-Trial", fontSize: 14, alignment: .center)
                    Spacer()
                    ButtonView(buttonName: "TAKE ME TO THE BOOKING!", color: .black){
                    }
                }
                .padding(.horizontal, 33)
                Spacer().frame(height: 20)
            }
        }
    }
}

struct VerifyAccountConfirmation_Previews: PreviewProvider {
    static var previews: some View {
        VerifyAccountConfirmation()
    }
}
