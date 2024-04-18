//
//  ProfileInfoWithChangePassword.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-18.
//

import SwiftUI

struct ProfileInfoWithChangePassword: View {
    public var data = ["First name", "Surname", "E-mail", "Mobile"]
    let imageWithData: [(String, String)] = [
        ("plus.circle.fill", "Address" ),
        ("minus.square", "Birthday" )
    ]
    public var year = "Year"
    public var date = "Date"
    var body: some View {
        ZStack{
            VStack{
                NavBarView(title: "MY PAGES")
                HeaderView()
                Spacer().frame(height: 20)
                imageView()
                Spacer().frame(height: 10)
                DetailBodyView(data: data, imageWithData: imageWithData , firstData: year, secondData: date)
                Spacer()
                BottomButtonsView()
            }
        }
        CustomTabbarView()
    }
}

struct ProfileInfoWithChangePassword_Previews: PreviewProvider {
    static var previews: some View {
        ProfileInfoWithChangePassword()
    }
}
