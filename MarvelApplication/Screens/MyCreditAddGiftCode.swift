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
            BackgroundView(startColor: .customBGTopColor, endColor: .customBGBottomColor)
            VStack(alignment: .leading){
                NavBarView(title: "MY PAGES")
                HeaderView()
                Spacer().frame(minHeight: 30, maxHeight: 60)
                Text("MY CREDITS")
                    .customText(fontName: .semibold, fontSize: 16, fontWeight: .semibold, leadingPadding: 25)
                Spacer().frame(height: 20)
                MyCreditBodyView()
                Spacer().frame(minHeight: 20, maxHeight: 40)
                VStack(alignment: .leading){
                    Text("Add gift card")
                        .customText(fontName: .light, fontSize: 20, fontWeight: .regular, leadingPadding: 30)
                        .foregroundColor(Color.customDarkGrayColor)
                    Spacer().frame(height: 15)
                    Text("Enter the unique code in the box and add")
                        .customText(fontName: .light, fontSize: 13, fontWeight: .regular, leadingPadding: 30)
                        .foregroundColor(Color.customDarkGrayColor)
                    Spacer().frame(height: 20)
                    TextField("", text: $text)
                        .propTextFieldCode()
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

extension TextField {
    func propTextFieldCode() -> some View {
        return self
            .multilineTextAlignment(.center)
            .frame(height: 64)
            .border(Color.gray, width: 3)
            .padding(.horizontal, 30)
    }
}
