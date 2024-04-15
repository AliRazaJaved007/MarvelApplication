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
                    .font(.custom("GraphikTrial-Light", size: 23))
                    .padding(.leading, 30)
                Rectangle()
                    .fill(Color.gray)
                    .frame(height: 2)
                Text("NEW PASSWORD")
                    .font(.custom("GraphikTrial-Light", size: 23))
                    .padding(.leading, 30)
                Rectangle()
                    .fill(Color.gray)
                    .frame(height: 2)
                Text("REPEAT NEW PASSWORD")
                    .font(.custom("GraphikTrial-Light", size: 23))
                    .padding(.leading, 30)
                Rectangle()
                    .fill(Color.gray)
                    .frame(height: 2)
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

