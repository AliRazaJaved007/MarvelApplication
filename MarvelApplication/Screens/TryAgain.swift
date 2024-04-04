//
//  TryAgain.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-04.
//

import SwiftUI

struct TryAgain: View {
    var body: some View {
        ZStack{
            VStack{
                NavBarView(title: "VERIFY ACCOUNT")
                Spacer().frame(height: 110)
                VStack(alignment: .center){
                    Text("A CONFIRMATION MESSAGE HAS BEEN SENT TO YOUR EMAIL ADDRESS. PLEASE FOLLOW THE INSTRUCTIONS TO VERIFY YOUR ACCOUNT!")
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
                        ButtonView(buttonName: "TRY AGAIN", color: Color(red: 98/255, green: 98/255, blue: 98/255))
                    }
                }
                .padding(.horizontal, 33)
                Spacer().frame(height: 50)
            }
        }
    }
}

struct TryAgain_Previews: PreviewProvider {
    static var previews: some View {
        TryAgain()
    }
}
