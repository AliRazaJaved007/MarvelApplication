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
                        .customText(fontName: "Graphik-Thin-Trial", fontSize: 14)
                        .foregroundColor(Color.customGrayTextColor)
                    Spacer()
                    ButtonView(buttonName: "TRY AGAIN", color: .customNormalGrayColor) {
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
