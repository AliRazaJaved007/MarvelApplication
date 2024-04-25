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
            NavigationLink(destination: CuttingColoring()) {
                TabBarItem(imageName: "house", text: "Home")
            }
            Spacer()
            NavigationLink(destination: DetailOptions()) {
                TabBarItem(imageName: "heart", text: "Favorites")
            }
            Spacer()
            NavigationLink(destination: GiftCardInfo()) {
                TabBarItem(imageName: "mouth", text: "Offers")
            }
            Spacer()
            NavigationLink(destination: HairTypeWithButton()) {
                TabBarItem(imageName: "magnifyingglass", text: "Search")
            }
            
            Spacer()
        }
        .background(Color.white)
        .padding(.top, 4)
        .edgesIgnoringSafeArea(.bottom)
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
