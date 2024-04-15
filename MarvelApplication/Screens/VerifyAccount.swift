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
                        .customText(fontName: "Graphik-Thin-Trial", fontSize: 14, alignment: .center)
                        .foregroundColor(Color.customGrayTextColor)
                    Spacer()
                    ButtonView(buttonName: "VERIFY MY NUMBER", color: .black){
                    }
                    ButtonView(buttonName: "SEND NEW CODE", color: .customNormalGrayColor){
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
