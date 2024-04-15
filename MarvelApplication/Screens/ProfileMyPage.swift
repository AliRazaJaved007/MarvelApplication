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
            BackgroundView(startColor: Color(red: 146/255, green: 146/255, blue: 146/255), endColor: Color(red: 230/255, green: 230/255, blue: 230/255))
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
                .resizable()
                .foregroundColor(Color.customLightGrayColor)
                .frame(width: 40, height: 35)
                .padding(.leading, 25)
            Spacer()
            Image("imageMap")
                .renderingMode(.original)
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: 80, height: 80)
                .clipShape(Circle())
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
                .customText(fontName: "GraphikTrial-Light", fontSize: 16, fontWeight: .regular)
                .foregroundColor(Color.customNormalGrayColor)
                .frame(height: 40)
                .padding(.leading, 33)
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
                    .customText(fontName: "GraphikTrial-Bold", fontSize: 16, fontWeight: .regular)
                    .foregroundColor(Color.customNormalGrayColor)
                    .frame(height: 48)
                    .padding(.leading, 33)
                Spacer()
                Image(systemName: imageName)
                    .padding(.trailing, 20)
            } else {
                Text(title)
                    .customText(fontName: "GraphikTrial-Light", fontSize: 16, fontWeight: .regular)
                    .foregroundColor(Color.customNormalGrayColor)
                    .frame(height: 48)
                    .padding(.leading, 33)
                Spacer()
                Image(systemName: imageName)
                    .padding(.trailing, 20)
            }
            
        }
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
                        .customText(fontName: "GraphikTrial-Light", fontSize: 16, fontWeight: .regular)
                        .foregroundColor(Color.customNormalGrayColor)
                        .frame(height: 40)
                        .padding(.leading, 33)
                    Spacer()
                }
                Text("LOCATION")
                    .customText(fontName: "GraphikTrial-Light", fontSize: 16, fontWeight: .regular)
                    .foregroundColor(Color.customNormalGrayColor)
                    .frame(height: 40)
                    .padding(.leading, 33)
            }
            DullSeparator(opacity: 0.5)
            HStack{
                Text("PERSONAL NUMBER")
                    .customText(fontName: "GraphikTrial-Light", fontSize: 16, fontWeight: .regular)
                    .foregroundColor(Color.customNormalGrayColor)
                    .frame(height: 35)
                    .padding(.leading, 33)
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
