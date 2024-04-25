//
//  HistoryBookingMyPage.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-03.
//

import SwiftUI

struct HistoryBookingMyPage: View {
    var body: some View {
        ZStack {
            VStack{
                NavBarView(title: LocalizationKeys.myPages.localized())
                HeaderView()
                Spacer().frame(height: 30)
                ListView()
            }
            .padding(.all, -10)
        }
        .navigationBarHidden(true)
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
            TextField(LocalizationKeys.Placeholder.localized(), text: $searchText)
                .propTextField(padding: 8)
            Image(systemName: "magnifyingglass")
                .propIcons(width: 20, height: 20)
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
                            .customText(fontName: .extralight , fontSize: 18)
                            .foregroundColor(.customDarkGrayColor)
                        Text(LocalizationKeys.salonName.localized())
                            .customText(fontName: .thin, fontSize: 15)
                            .foregroundColor(.customPinkColor)
                            //.lineLimit(1)
                        Spacer()
                        HStack {
                            Spacer()
                            Text(LocalizationKeys.timeYesterday.localized())
                                .frame(minWidth: 100, alignment: .trailing)
                            Image(systemName: "chevron.forward")
                        }
                        .frame(width: 100)
                        .padding(.trailing, 20)
                        .padding(.horizontal, 20)
                    }
                    Text(LocalizationKeys.greetingMessage.localized())
                        .customText(fontName: .light , fontSize: 15)
                        .foregroundColor(.customLightGrayColor)
                }
                .padding(.leading, 20)
            }
        }
        .listStyle(PlainListStyle())
        .padding(0)
    }
}
