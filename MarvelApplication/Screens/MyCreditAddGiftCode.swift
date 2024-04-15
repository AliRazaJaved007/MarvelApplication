//
//  MyCreditAddGiftCode.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-04.
//

import SwiftUI

struct MyCreditAddGiftCode: View {
    @State private var text: String = ""
    var body: some View {
        ZStack{
            BackgroundView(startColor: Color(red: 146/255, green: 146/255, blue: 146/255), endColor: Color(red: 230/255, green: 230/255, blue: 230/255))
            VStack(alignment: .leading){
                NavBarView(title: "MY PAGES")
                HeaderView()
                Spacer().frame(minHeight: 30, maxHeight: 60)
                Text("MY CREDITS")
                    .customText(fontName: "GraphikTrial-Semibold", fontSize: 16, fontWeight: .semibold)
                    .padding(.leading, 25)
                Spacer().frame(height: 20)
                MyCreditBodyView()
                Spacer().frame(minHeight: 20, maxHeight: 40)
                VStack(alignment: .leading){
                    Text("Add gift card")
                        .customText(fontName: "GraphikTrial-Light", fontSize: 20, fontWeight: .regular)
                        .foregroundColor(Color.customDarkGrayColor)
                        .padding(.leading, 30)
                    Spacer().frame(height: 15)
                    Text("Enter the unique code in the box and add")
                        .customText(fontName: "GraphikTrial-Light", fontSize: 13, fontWeight: .regular)
                        .foregroundColor(Color.customDarkGrayColor)
                        .padding(.leading, 30)
                    Spacer().frame(height: 20)
                    TextField("", text: $text)
                        .multilineTextAlignment(.center)
                        .frame(height: 64)
                        .border(Color.gray, width: 3)
                        .padding(.horizontal, 30)
                    Spacer().frame(height: 16)
                }
                ButtonView(buttonName: "Save", color: .black){
                    
                }
                    .padding(.leading, 30)
                Spacer()
            }
        }
    }
}

struct MyCreditAddGiftCode_Previews: PreviewProvider {
    static var previews: some View {
        MyCreditAddGiftCode()
    }
}

