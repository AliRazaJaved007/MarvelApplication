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

