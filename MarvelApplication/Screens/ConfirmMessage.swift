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
                        ButtonView(buttonName: "OK", color: .black)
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
