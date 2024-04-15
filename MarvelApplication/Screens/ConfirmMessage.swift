//
//  ConfirmMessage.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-04.
//

import SwiftUI

struct ConfirmMessage: View {
    var body: some View {
        ZStack{
            VStack{
                NavBarView(title: "CREATE ACCOUNT")
                Spacer().frame(height: 110)
                VStack(alignment: .center){
                    Text("YOUR MOBILE NUMBER IS NOW\nCONFIRMED!")
                        .customText(fontName: "Graphik-Thin-Trial", fontSize: 14, alignment: .center)
                        .foregroundColor(Color.customGrayTextColor)
                    Spacer()
                    ButtonView(buttonName: "OK", color: .black){
                    }
                }
                .padding(.horizontal, 33)
                Spacer().frame(height: 20)
            }
        }
    }
}

struct ConfirmMessage_Previews: PreviewProvider {
    static var previews: some View {
        ConfirmMessage()
    }
}
