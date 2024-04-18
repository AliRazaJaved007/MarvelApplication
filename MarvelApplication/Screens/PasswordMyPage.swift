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
            NavBarView(title: "MY PAGES")
            HeaderView()
            Spacer().frame(height: 140)
            VStack(alignment: .leading, spacing: 20){
                Text("OLD PASSWORD")
                    .customText(fontName: .extralight , fontSize: 23, leadingPadding: 30)
                    .foregroundColor(.customGrayColor)
                HorizontalLine(height: 2)
                Text("NEW PASSWORD")
                    .customText(fontName: .extralight , fontSize: 23, leadingPadding: 30)
                    .foregroundColor(.customGrayColor)
                HorizontalLine(height: 2)
                Text("REPEAT NEW PASSWORD")
                    .customText(fontName: .extralight , fontSize: 23, leadingPadding: 30)
                    .foregroundColor(.customGrayColor)
                HorizontalLine(height: 2)
            }
            Spacer()
            ButtonView(buttonName: "SAVE", color: .black){}
            Spacer().frame(height: 20)
            
        }
    }
}

struct PasswordMyPage_Previews: PreviewProvider {
    static var previews: some View {
        PasswordMyPage()
    }
}

