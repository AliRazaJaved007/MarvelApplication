//
//  HairTypeWithNote.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-04.
//

import SwiftUI

struct HairTypeWithNote: View {
    var body: some View {
        ZStack{
            BackgroundView(startColor: Color(red: 255/255, green: 255/255, blue: 255/255), endColor: Color(red: 255/255, green: 255/255, blue: 255/255))
            VStack(alignment: .leading){
                NavBarView(title: "MY PAGES")
                HeaderView()
                Spacer().frame(height: 8)
                AutoSliderView()
                Spacer().frame(height: 50)
                HairTypeView()
                Spacer()
                HStack{
                    Text("Important to know about me")
                        .modifier(CustomTextStyle(
                            fontName: "GraphikTrial-Light",
                            fontSize: 16,
                            weight: .regular,
                            lineSpacing: 13,
                            kerning: 0.06,
                            align: .leading))
                        .foregroundColor(Color(red: 237/255, green: 152/255, blue: 152/255))
                        .frame(height: 48)
                        .padding(.leading, 33)
                    Spacer()
                    Image(systemName: "chevron.forward")
                        .padding(.trailing, 50)
                }
                Spacer()
                BottomButtonsView()
            }
        }
        CustomTabbarView()
    }
}

struct HairTypeWithNote_Previews: PreviewProvider {
    static var previews: some View {
        HairTypeWithNote()
    }
}

struct BottomButtonsView: View {
    var body: some View {
        HStack(){
            //Spacer()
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
