//
//  ProfileInfo2.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-04.
//

import SwiftUI

struct ProfileInfo2: View {
    public var data = ["First name", "Surname", "E-mail", "Mobile"]
    let imageWithData: [(String, String)] = [
            ("plus.circle.fill", "Address" ),
            ("minus.square", "Birthday" )
        ]
    public var year = "Year"
    public var date = "Date"
    var body: some View {
        ZStack{
            BackgroundView(startColor: Color(red: 255/255, green: 255/255, blue: 255/255), endColor: Color(red: 255/255, green: 255/255, blue: 255/255))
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

struct ProfileInfo2_Previews: PreviewProvider {
    static var previews: some View {
        ProfileInfo2()
    }
}
