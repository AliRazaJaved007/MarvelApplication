//
//  InstructionsMyPage.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-04.
//

import SwiftUI

struct InstructionsMyPage: View {
    @State private var data = textDataFiveSix
    var body: some View {
        ZStack{
            VStack(alignment: .leading){
                NavBarView(title: "MY PAGES")
                HeaderView()
                Spacer().frame(height: 25)
                VStack{
                    CrossButtonView()
                    TitleTextView(title: "WHY TELL ME MORE ABOUT YOURSELF?")
                    TextDataView(data: data, align: .center)
                }
                Spacer()
                BottomButtonsView()
            }
        }
        CustomTabbarView()
    }
}

struct InstructionsMyPage_Previews: PreviewProvider {
    static var previews: some View {
        InstructionsMyPage()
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

struct CrossButtonView: View {
    var body: some View {
        HStack{
            Spacer()
            Button(action: {
            }) {
                Image(systemName: "multiply")
                    .resizable()
                    .frame(width: 20, height: 20)
                    .font(.custom("GraphikTrial-Medium", size: 10))
                    .foregroundColor(.black)
            }
            .padding(.horizontal, 35)
        }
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

struct BottomButtonsView: View {
    var body: some View {
        HStack(){
            Button{
            } label: {
                Text("ABOUT ME")
                    .font(.system(size: 13, weight: .regular, design: .default))
                    .foregroundColor(.black)
                    .frame(minHeight: 30)
            }
            Spacer()
            Button{
            } label: {
                Text("VALUE CREDITS")
                    .font(.system(size: 13, weight: .regular, design: .default))
                    .foregroundColor(.black)
                    .frame(minHeight: 30)
            }
            Spacer()
            Button{
            } label: {
                Text("GIFT CARDS")
                    .font(.system(size: 13, weight: .regular, design: .default))
                    .foregroundColor(.black)
                    .frame(minHeight: 30)
            }
        }
        .padding(.horizontal, 40)
        .frame(height: 45)
        .background(Color(red: 239/255, green: 247/255, blue: 245/255))
    }
}
