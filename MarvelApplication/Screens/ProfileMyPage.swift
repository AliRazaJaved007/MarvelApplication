//
//  ProfileMyPage.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-04.
//

import SwiftUI

struct ProfileMyPage: View {
    var body: some View {
        ZStack{
            BackgroundView(startColor: .customBGTopColor, endColor: .customBGBottomColor)
            VStack{
                NavBarView(title: "MY PAGES")
                HeaderView()
                Spacer().frame(height: 20)
                imageView()
                Spacer().frame(height: 10)
                WholeBodyView()
                Spacer()
            }
        }
    }
}

struct ProfileMyPage_Previews: PreviewProvider {
    static var previews: some View {
        ProfileMyPage()
    }
}

struct imageView: View {
    var body: some View {
        HStack{
            Image(systemName: "camera.fill")
                .propIcons(width: 40, height: 35, foregroundColor: .gray)
                .padding(.leading, 25)
            Spacer()
            Image("imageMap")
                .propImage(width: 80, height: 80)
                .padding(.trailing, 25)
        }
        .padding(.horizontal, 10)
    }
}

struct UpperRowView: View {
    let title: String
    
    var body: some View {
        VStack(alignment: .leading) {
            Text(title)
                .customTextProperties
        }
    }
}
struct BottomRowView: View {
    let title: String
    let imageName: String
    let isAboutMe: Bool
    
    var body: some View {
        HStack {
            if isAboutMe {
                Text(title)
                    .customTextProperties
                Spacer()
                Image(systemName: imageName)
                    .padding(.trailing, 20)
            } else {
                Text(title)
                    .customTextProperties
                Spacer()
                Image(systemName: imageName)
                    .padding(.trailing, 20)
            }
        }
        .frame(height: 40)
    }
}

struct DullSeparator: View {
    let opacity: Double
    
    var body: some View {
        Rectangle()
            .fill(Color.white.opacity(opacity))
            .frame(height: 1.5)
    }
}

struct WholeBodyView: View {
    let titles = ["FIRST NAME", "SURNAME", "MOBILE NO", "ADDRESS"]
    let data: [(String, String)] = [
        ("PAYMENT DETAILS", "chevron.forward"),
        ("PASSWORD", "chevron.forward"),
        ("ABOUT ME", "chevron.forward")
    ]
    let count = 8
    var body: some View {
        VStack(alignment: .leading) {
            ForEach(titles.indices, id: \.self) { index in
                UpperRowView(title: titles[index])
                DullSeparator(opacity: Double(count - index) / Double(count))
            }
            ZStack{
                HStack{
                    Text("ZIP NO")
                        .customTextProperties
                    Spacer()
                }
                Text("LOCATION")
                    .customTextProperties
            }
            DullSeparator(opacity: 0.5)
            HStack{
                Text("PERSONAL NUMBER")
                    .customTextProperties
                Spacer()
                Text("*** ******")
                    .padding(.trailing, 20)
            }
            DullSeparator(opacity: 0.4)
            let initialOpacity: Double = 0.4
            let totalData = data.count
            ForEach(data.indices, id: \.self) { index in
                let item = data[index]
                if item.0 == "ABOUT ME" {
                    BottomRowView(title: item.0, imageName: item.1, isAboutMe: true)
                } else {
                    BottomRowView(title: item.0, imageName: item.1, isAboutMe: false)
                }
                let dataOpacity = initialOpacity * Double(totalData - index) / Double(totalData)
                DullSeparator(opacity: dataOpacity)
            }
        }
    }
}

extension Text {
    var customTextProperties: some View {
        self.customText(fontName: .light, fontSize: 16, fontWeight: .regular, leadingPadding: 33)
            .foregroundColor(.customNormalGrayColor)
            .frame(height: 40)
    }
}
