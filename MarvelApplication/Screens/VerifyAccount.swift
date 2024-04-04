//
//  VerifyAccount.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-04.
//

import SwiftUI

struct VerifyAccount: View {
    var body: some View {
        ZStack{
            VStack{
                NavBarView(title: "VERIFY ACCOUNT")
                Spacer().frame(height: 110)
                VStack(alignment: .center){
                    Text("PLEASE ENTER THE NUMBER CODE YOU SHOULD HAVE BEEN SENT TO YOUR MOBILE TO VERIFY YOUR MOBILE NUMBER")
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

struct VerifyAccount_Previews: PreviewProvider {
    static var previews: some View {
        VerifyAccount()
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
