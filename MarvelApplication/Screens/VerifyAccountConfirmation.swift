//
//  VerifyAccountConfirmation.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-18.
//

import SwiftUI

struct VerifyAccountConfirmation: View {
    var body: some View {
        ZStack{
            VStack{
                NavBarView(title: LocalizationKeys.verifyAccountTitle.localized())
                Spacer().frame(height: 110)
                VStack(alignment: .center){
                    Text(LocalizationKeys.emailVerifiedMessage.localized())
                        .customText(fontName: .thin , fontSize: 14, alignment: .center)
                        .foregroundColor(.customGrayTextColor)
                    Spacer().frame(height: 130)
                    Text(LocalizationKeys.welcomeMessage.localized())
                        .customText(fontName: .thin, fontSize: 14, alignment: .center)
                    Spacer()
                    NavigationLink(destination: TermsOfUse()){
                        ButtonView(buttonName: LocalizationKeys.takeMeToBookingButton.localized(), color: .black){
                        }
                    }
                }
                .padding(.horizontal, 33)
                Spacer().frame(height: 20)
            }
            .navigationBarHidden(true)
        }
    }
}

struct VerifyAccountConfirmation_Previews: PreviewProvider {
    static var previews: some View {
        VerifyAccountConfirmation()
    }
}
