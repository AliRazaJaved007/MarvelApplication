//
//  CommentsMyPage.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-04.
//

import SwiftUI

struct CommentsMyPage: View {
    @State private var data = [LocalizationKeys.beforeVisits.localized(),
                               LocalizationKeys.allergicTo.localized(),
                               LocalizationKeys.hairProducts.localized(),
                               LocalizationKeys.problemsWith.localized(),
                               LocalizationKeys.otherComments.localized()
    ]
    var body: some View {
        ZStack {
            VStack{
                NavBarView(title: LocalizationKeys.myPages.localized())
                HeaderView()
                Spacer().frame(height: 60)
                List{
                    ForEach(data, id: \.self) { item in
                        VStack(alignment: .leading) {
                            Spacer()
                            Text(item)
                                .customText(fontName: .light, fontSize: 16, fontWeight: .regular)
                                .foregroundColor(.customNormalGrayColor)
                                .frame(minHeight: 30)
                            Spacer()
                        }
                    }
                    .listSectionSeparator(.hidden, edges: .bottom)
                }
                .listStyle(PlainListStyle())
                Spacer()
            }
        }
        .navigationBarHidden(true)
        CustomTabbarView()
    }
}

struct CommentsMyPage_Previews: PreviewProvider {
    static var previews: some View {
        CommentsMyPage()
    }
}
