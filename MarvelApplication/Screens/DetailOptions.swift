//
//  DetailOptions.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-04.
//

import SwiftUI

struct DetailOptions: View {
    let title = [
        "HOW IT WORKS", "CUSTOMER SERVICE", "NEWSLETTER", "BLOG",
        "TELL A FRIEND", "FOLLOW US", "TERMS", "COMMON QUESTIONS",
        "GIVE AWAY GIFT CARDS", "CHOOSE STYLEFINDER FEMALE/ \nMALE",
        "CHANGE CITY"
    ]
    var body: some View {
        GeometryReader { geometry in
            VStack(spacing: 0) {
                NavBarView(title: "MY PAGES")
                Spacer().frame(height: 10)
                HeaderView()
                Spacer().frame(height: 25)
                BodyListView(title: title, spacing: 35)
                Spacer()
            }
        }
    }
//    var body: some View {
//        ZStack{
//            VStack{
//                Spacer().frame(maxHeight: 60)
//                NavBarView(title: "MY PAGES")
//                HeaderView()
//                Spacer().frame(height: 25)
//                BodyListView(title: title, spacing: 35)
//                Spacer()
//            }
//        }
//    }
}

struct DetailOptions_Previews: PreviewProvider {
    static var previews: some View {
        DetailOptions()
    }
}

struct BodyListView: View {
    let title: [ String]
    let spacing: CGFloat
    var body: some View {
        VStack(alignment: .leading){
            ForEach(title, id: \.self) {index in
                HStack{
                    Text(index)
                        .modifier(CustomTextStyle(
                            fontName: "GraphikTrial-Light",
                            fontSize: 18,
                            weight: .regular,
                            lineSpacing: 13,
                            kerning: 0.06,
                            align: .leading))
                        .foregroundColor(.black)
                        .padding(.leading, 33)
                    if index == "SPARA SOM FÖRVAL" {
                        Spacer()
                        Image(systemName: "checkmark")
                            .resizable()
                            .frame(width: 24, height: 18)
                            .padding(.trailing, 40)
                    } else {
                        Spacer()
                        Image(systemName: "chevron.forward")
                            .padding(.trailing, 40)
                    }
                }
                Spacer().frame(height: spacing)
            }
        }
    }
}
