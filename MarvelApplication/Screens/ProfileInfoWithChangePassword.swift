//
//  ProfileInfoWithChangePassword.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-18.
//

import SwiftUI

struct ProfileInfoWithChangePassword: View {
    public var data = [LocalizationKeys.firstName.localized(),
                       LocalizationKeys.surname.localized(),
                       LocalizationKeys.emailCapital.localized(),
                       LocalizationKeys.mobile.localized()]
    let imageWithData: [(String, String)] = [
        ("plus.circle.fill", LocalizationKeys.address.localized() ),
        ("minus.square", LocalizationKeys.birthday.localized() )
    ]
    public var year = LocalizationKeys.year.localized()
    public var date = LocalizationKeys.date.localized()
    var body: some View {
        ZStack{
            VStack{
                NavBarView(title: LocalizationKeys.myPages.localized())
                HeaderView()
                Spacer().frame(height: 20)
                imageView()
                Spacer().frame(height: 10)
                DetailBodyView(data: data, imageWithData: imageWithData , firstData: year, secondData: date)
                Spacer()
                BottomButtonsView()
            }
        }
        .navigationBarHidden(true)
        CustomTabbarView()
    }
}

struct ProfileInfoWithChangePassword_Previews: PreviewProvider {
    static var previews: some View {
        ProfileInfoWithChangePassword()
    }
}
