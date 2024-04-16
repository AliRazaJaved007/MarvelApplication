//
//  Header.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-03.
//

import SwiftUI

struct NavBarView: View {
    let title: String
    var body: some View {
        HStack{
            //Spacer().frame(width: 2)
            Image(systemName: "chevron.backward")
                .frame(width: 20, height: 15)
            Spacer()
            Text(title)
                .font(.custom("GraphikTrial-Semibold", size: 18))
            Spacer()
            Image(systemName: "person.fill")
                .resizable()
                .frame(width: 20, height: 20)
                //.padding(.trailing, 35)
        }
        .padding(.horizontal, 35)
    }
}

struct HeaderView: View {
    var body: some View {
        HStack(spacing: 15){
            Text("CUSTOMER\nNUMBER. 1034")
                .font(.custom("Graphik-Thin-Trial", size: 13))
                .foregroundColor(.white)
                .padding(.leading, 29)
            Spacer().frame(width: 80)
            Image(systemName: "calendar")
                .resizable()
                .foregroundColor(.white)
                .frame(width: 30, height: 30)
            Image(systemName: "message")
                .resizable()
                .foregroundColor(.white)
                .frame(width: 30, height: 30)
            Image(systemName: "person.circle")
                .resizable()
                .foregroundColor(.white)
                .frame(width: 30, height: 30)
            Spacer()
        }
        .frame(maxWidth: .infinity)
        .frame(height: 56)
        .background(Color.black)
    }
}
