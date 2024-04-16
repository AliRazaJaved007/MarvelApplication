//
//  TabbarView.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-03.
//

import SwiftUI
struct CustomTabbarView: View {
    var body: some View {
        HStack {
            Spacer()
            TabBarItem(imageName: "house", text: "Home")
            Spacer()
            TabBarItem(imageName: "heart", text: "Favorites")
            Spacer()
            TabBarItem(imageName: "mouth", text: "Offers")
            Spacer()
            TabBarItem(imageName: "magnifyingglass", text: "Search")
            Spacer()
        }
        .background(Color.white)
        .padding(.top, 4)
        .edgesIgnoringSafeArea(.bottom)
        //.shadow(color: Color.black.opacity(0.1), radius: 10, x: 0, y: -5)
    }
}


struct TabBarItem: View {
    let imageName: String
    let text: String
    
    var body: some View {
        VStack {
            Image(systemName: imageName)
                .foregroundColor(.black)
            Text(text)
                .font(.caption)
        }
        .padding(8)
        .foregroundColor(.gray)
    }
}
