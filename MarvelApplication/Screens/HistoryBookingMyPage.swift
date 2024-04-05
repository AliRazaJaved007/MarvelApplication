//
//  HistoryBookingMyPage.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-03.
//

import SwiftUI

struct HistoryBookingMyPage: View {
    var body: some View {
        VStack{
            Spacer().frame(height: 20)
            NavBarView(title: "MY PAGES")
            HeaderView()
            Spacer().frame(height: 30)
            ListView()
        }
        .padding(.all, -10)
        CustomTabbarView()
    }
}

struct HistoryBookingMyPage_Previews: PreviewProvider {
    static var previews: some View {
        HistoryBookingMyPage()
    }
}

struct ListView: View {
    @State private var listOfName = name
    @State private var searchText = ""
    var body: some View {
        ZStack {
            TextField("SEARCH", text: $searchText)
                .border(Color.gray, width: 1)
                .cornerRadius(4.0)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding(.leading, 8)
            
            Image(systemName: "magnifyingglass")
                .foregroundColor(.black)
                .frame(width: 25, height: 25)
                .offset(x: 130, y: 0)
            
        }
        .padding(.horizontal, 30)
        Spacer().frame(height: 15)
        Divider()
        List {
            ForEach(listOfName.filter {
                searchText.isEmpty ? true : $0.localizedCaseInsensitiveContains(searchText)
            }, id: \.self) { result in
                VStack(spacing: 10) {
                    HStack {
                        Text(result)
                            .customText(fontName: "GraphikTrial-Extralight", fontSize: 20)
                            .foregroundColor(Color.customGrayColor)
                        Spacer().frame(width: 20)
                        Text("FEKKAI")
                            .customText(fontName: "Graphik-Thin-Trial", fontSize: 15)
                            .foregroundColor(Color.customPinkColor)
                            .lineLimit(1)
                        Spacer()
                        HStack {
                            Spacer()
                            Text("yesterday")
                                .frame(minWidth: 100, alignment: .trailing)
                            Image(systemName: "chevron.forward")
                        }
                        .frame(width: 100)
                        .padding(.trailing, 20)
                        .padding(.horizontal, 20)
                    }
                    Text("Hi, we can talk about any loops\nwhen you come in so I can feel your hair...")
                        .customText(fontName: "GraphikTrial-Light", fontSize: 15)
                        .foregroundColor(Color.customLightGrayColor)
                        .lineLimit(2)
                        .lineSpacing(5)
                        .padding(.leading, 25)
                }
                .padding(.leading, 20)
            }
        }
        .listStyle(PlainListStyle())
        .padding(0)
    }
}
