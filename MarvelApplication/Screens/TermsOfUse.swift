//
//  TermsOfUse.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-18.
//

import SwiftUI

struct TermsOfUse: View {
    @State private var data = textDataEightThree
    var body: some View {
        ZStack{
            VStack(alignment: .leading){
                NavBarView(title: LocalizationKeys.verifyAccountTitle.localized())
                Spacer().frame(height: 50)
                VStack{
                    VStack{
                        TitleTextView(title: LocalizationKeys.useOfTermTitle.localized())
                        HorizontalLine(height: 2, width: 95)
                    }
                    .padding(.horizontal, 100)
                    TextDataView(data: data, align: .center)
                }
                Spacer()
            }
            .navigationBarHidden(true)
        }
    }
}

struct TermsOfUse_Previews: PreviewProvider {
    static var previews: some View {
        TermsOfUse()
    }
}
