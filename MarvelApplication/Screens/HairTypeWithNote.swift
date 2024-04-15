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
                        .customText(fontName: "GraphikTrial-Light", fontSize: 16)
                        .foregroundColor(Color.customPinkColor)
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
