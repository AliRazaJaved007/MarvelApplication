//
//  UseOfTerm.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-04.
//

import SwiftUI

struct UseOfTerm: View {
    @State private var data = textDataEightThree
    var body: some View {
        ZStack{
            VStack(alignment: .leading){
                NavBarView(title: "VERIFY ACCOUNT")
                Spacer().frame(height: 50)
                VStack{
                    VStack{
                        TitleTextView(title: "TERMS OF USE")
                        Rectangle()
                            .frame(width: 95, height: 2)
                            .foregroundColor(Color.gray)
                    }
                    .padding(.horizontal, 100)
                    TextDataView(data: data, align: .center)
                }
                Spacer()
            }
        }
    }
}

struct UseOfTerm_Previews: PreviewProvider {
    static var previews: some View {
        UseOfTerm()
    }
}

struct TitleTextView: View {
    let title: String
    var body: some View {
        VStack(alignment: .center) {
            Text(title)
                .font(.system(size: 13, weight: .regular, design: .default))
                .foregroundColor(.black)
                .lineLimit(nil)
        }
        .padding(.horizontal, 33)
    }
}

struct TextDataView: View {
    let data: String
    let align: TextAlignment?
    var body: some View {
        VStack(alignment: .trailing){
            Spacer().frame(height: 20)
            Text(data)
                .modifier(CustomTextStyle(
                    fontName: "GraphikTrial-Regular",
                    fontSize: 14,
                    weight: .regular,
                    lineSpacing: 7,
                    kerning: -0.222666666,
                    align: align))
                .foregroundColor(Color(UIColor(red: 131/255, green: 117/255, blue: 117/255, alpha: 1)))
            
            
        }
        .padding(.horizontal, 33)
    }
}
