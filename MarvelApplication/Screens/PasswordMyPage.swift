//
//  PasswordMyPage.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-03.
//

import SwiftUI

struct PasswordMyPage: View {
    var body: some View {
        VStack{
            NavBarView(title: LocalizationKeys.myPages.localized())
            HeaderView()
            Spacer().frame(height: 140)
            VStack(alignment: .leading, spacing: 20){
                Text(LocalizationKeys.oldPassword.localized())
                    .customText(fontName: .extralight , fontSize: 23, leftPadding: 30)
                    .foregroundColor(.customGrayColor)
                HorizontalLine(height: 2)
                Text(LocalizationKeys.newPassword.localized())
                    .customText(fontName: .extralight , fontSize: 23, leftPadding: 30)
                    .foregroundColor(.customGrayColor)
                HorizontalLine(height: 2)
                Text(LocalizationKeys.repeatNewPassword.localized())
                    .customText(fontName: .extralight , fontSize: 23, leftPadding: 30)
                    .foregroundColor(.customGrayColor)
                HorizontalLine(height: 2)
            }
            Spacer()
            ButtonView(buttonName: LocalizationKeys.saveButton.localized() , color: .black){}
            Spacer().frame(height: 20)
            
        }
        .navigationBarHidden(true)
    }
}

struct PasswordMyPage_Previews: PreviewProvider {
    static var previews: some View {
        PasswordMyPage()
    }
}

