//
//  BytStad.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-04.
//

import SwiftUI

struct BytStad: View {
    let title = ["STOCKHOLM", "GOTHENBURG", "MALMO", "UPPSALA", "LINK PING", "VÄSTERÅS", "SPARA SOM FÖRVAL"]
    var body: some View {
        ZStack{
            VStack{
                NavBarView(title: "BYT STAD")
                //HeaderView()
                Spacer().frame(height: 110)
                BodyListView(title: title, spacing: 50)
                Spacer()
            }
        }
    }
}

struct BytStad_Previews: PreviewProvider {
    static var previews: some View {
        BytStad()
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
