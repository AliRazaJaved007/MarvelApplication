//
//  Header.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-03.
//

import SwiftUI

struct NavBarView: View {
    @Environment(\.presentationMode) var presentationMode
    let title: String
    var body: some View {
        HStack{
            Button(action: {
                presentationMode.wrappedValue.dismiss()
            }) {
                Image(systemName: "chevron.backward")
                    .foregroundColor(.black)
                    .frame(width: 20, height: 15)
            }
            Spacer()
            Text(title)
                .font(.custom("GraphikTrial-Semibold", size: 18))
            Spacer()
            NavigationLink(destination: BytStad()) {
                Image(systemName: "person.fill")
                    .resizable()
                    .foregroundColor(.black)
                    .frame(width: 20, height: 20)
            }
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
            NavigationLink(destination: ChatMyPage()) {
                Image(systemName: "message")
                    .resizable()
                    .foregroundColor(.white)
                    .frame(width: 30, height: 30)
            }
            NavigationLink(destination: ProfileMyPage()) {
                Image(systemName: "person.circle")
                    .resizable()
                    .foregroundColor(.white)
                    .frame(width: 30, height: 30)
            }
            Spacer()
        }
        .frame(maxWidth: .infinity)
        .frame(height: 56)
        .background(Color.black)
    }
}
