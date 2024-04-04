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
                        .modifier(CustomTextStyle(
                            fontName: "Graphik-Thin-Trial",
                            fontSize: 14,
                            weight: .regular,
                            lineSpacing: (17.95 - 14),
                            kerning: -0.05,
                            align: .center))
                        .foregroundColor(Color(red: 79/255, green: 74/255, blue: 74/255))
                    Spacer().frame(height: 130)
                    Text("WELCOME TO STYLEFINDR! THANKS!")
                        .modifier(CustomTextStyle(
                            fontName: "Graphik-Thin-Trial",
                            fontSize: 14,
                            weight: .regular,
                            lineSpacing: (17.95 - 14),
                            kerning: -0.05,
                            align: .center))
                    Spacer()
                    Button {
                    } label: {
                        ButtonView(buttonName: "TAKE ME TO THE BOOKING!", color: .black)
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
