//
//  CommentsMyPage.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-04.
//

import SwiftUI

struct CommentsMyPage: View {
    @State private var data = nineteenthData
    var body: some View {
        ZStack {
            VStack{
                NavBarView(title: "MY PAGES")
                HeaderView()
                Spacer().frame(height: 60)
                List{
                    ForEach(data, id: \.self) { item in
                        VStack(alignment: .leading) {
                            Spacer()
                            Text(item)
                                .customText(fontName: "GraphikTrial-Light", fontSize: 16, fontWeight: .regular)
                                .foregroundColor(Color.customNormalGrayColor)
                                .frame(minHeight: 30)
                                .lineLimit(nil)
                            Spacer()
                        }
                    }
                    .listSectionSeparator(.hidden, edges: .bottom)
                }
                .listStyle(PlainListStyle())
                Spacer()
            }
        }
        CustomTabbarView()
    }
}

struct CommentsMyPage_Previews: PreviewProvider {
    static var previews: some View {
        CommentsMyPage()
    }
}
