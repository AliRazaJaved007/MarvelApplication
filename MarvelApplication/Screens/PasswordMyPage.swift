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
            Button {
            } label: {
                ButtonView(buttonName: "Save", color: .black)
            }
            Spacer().frame(height: 20)
            
        }
    }
}

struct PasswordMyPage_Previews: PreviewProvider {
    static var previews: some View {
        PasswordMyPage()
    }
}
struct ButtonView: View {
    var buttonName: String
    var color: Color
    var body: some View {
        Text(buttonName)
            .font(.system(size: 20, weight: .medium, design: .default))
            .foregroundColor(.white)
            .frame(width: 330, height: 70)
            .background(color)
    }
}
