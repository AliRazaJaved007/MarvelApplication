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
            VStack(alignment: .leading){
                NavBarView(title: LocalizationKeys.myPages.localized())
                HeaderView()
                Spacer().frame(height: 8)
                AutoSliderView()
                Spacer().frame(height: 50)
                HairTypeView()
                Spacer()
                HStack{
                    Text(LocalizationKeys.importantNote.localized())
                        .customText(fontName: .light , fontSize: 16, leadingPadding: 25)
                        .foregroundColor(.customPinkColor)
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
