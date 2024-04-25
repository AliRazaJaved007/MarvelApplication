//
//  BookingMyPage.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-03.
//

import SwiftUI

struct BookingMyPage: View {
    @State private var title = LocalizationKeys.acrylicNailsTitle.localized()
    @State private var subTitle = LocalizationKeys.acrylicNailsSutitle.localized()
    @State private var code = LocalizationKeys.acrylicNailsCode.localized()
    @State private var address = LocalizationKeys.acrylicNailsAddress.localized()
    
    var body: some View {
        NavigationStack{
            VStack {
                NavBarView(title: LocalizationKeys.myPages.localized())
                HeaderView()
                Spacer().frame(height: 50)
                MiddleBodyView(
                    title: title,
                    subTitle: subTitle,
                    code: code,
                    address: address
                )
                Spacer().frame(height: 50)
                BottomBodyView()
                Spacer().frame(minHeight: 60, maxHeight: 100)
                NavigationLink(destination: HistoryBookingMyPage()) {
                    Button(LocalizationKeys.bookAgain.localized()) {
                    }
                    .font(BookAgainButton.font)
                    .foregroundColor(.black)
                }
                Spacer()
            }
        }
    }
}

struct BookingMyPage_Previews: PreviewProvider {
    static var previews: some View {
        BookingMyPage()
    }
}

struct MiddleBodyView: View {
    let title: String
    let subTitle: String
    let code: String
    let address: String
    var body: some View {
        HStack{
            Spacer().frame(width: 8)
            VStack(alignment: .leading, spacing: 9){
                Text(title)
                    .customText(fontName: .thin, fontSize: 16, fontWeight: .medium)
                    .lineLimit(nil)
                Text(subTitle)
                    .customText(fontName: .thin, fontSize: 16, fontWeight: .medium)
                    .foregroundColor(.customPinkColor)
                Text(code)
                Text(address)
            }
            Spacer()
            Image("imageMap")
                .renderingMode(.original)
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: 100, height: 100)
                .clipShape(Circle())
                .padding(.bottom, 25)
            Spacer().frame(width: 10)
        }
        .padding(.horizontal, 18)
    }
}

struct BottomBodyView: View {
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 20) {
                Text(LocalizationKeys.start.localized())
                    .customText(fontName: .light, fontSize: 14)
                    .foregroundColor(.customGrayColor)
                VStack(alignment: .leading) {
                    Text("Wed 3 Dec 2016")
                        .customText(fontName: .bold, fontSize: 16, fontWeight: .medium)
                        .foregroundColor(.customLightGrayColor)
                    Text("At 10.40")
                        .customText(fontName: .bold, fontSize: 16, fontWeight: .medium)
                        .foregroundColor(.customLightGrayColor)
                }
                Text(LocalizationKeys.reservation.localized())
                    .customText(fontName: .light, fontSize: 14, alignment: .leading)
                    .foregroundColor(.customLightGrayColor)
                Text(LocalizationKeys.costOfBooking.localized())
                    .customText(fontName: .light, fontSize: 14, alignment: .leading)
                    .foregroundColor(.customLightGrayColor)
                Text(LocalizationKeys.paymentMethods.localized())
                    .customText(fontName: .light, fontSize: 14, alignment: .leading)
                    .foregroundColor(.customLightGrayColor)
                Text("+46 8 4114711")
                    .customText(fontName: .bold, fontSize: 16, fontWeight: .medium)
                    .foregroundColor(.customDarkGrayColor)
                Text(LocalizationKeys.practitioner.localized())
                    .customText(fontName: .light, fontSize: 14, alignment: .leading)
                    .foregroundColor(.customLightGrayColor)
            }
            Spacer()
            VStack(alignment: .leading, spacing: 18) {
                Text(LocalizationKeys.clear.localized())
                    .customText(fontName: .light, fontSize: 14, alignment: .leading)
                    .foregroundColor(.customGrayColor)
                VStack(alignment: .leading) {
                    Text("Wed 3 Dec 2016")
                        .customText(fontName: .bold, fontSize: 16, fontWeight: .medium)
                        .foregroundColor(.customLightGrayColor)
                    Text("At 10.40")
                        .customText(fontName: .bold, fontSize: 16, fontWeight: .medium)
                        .foregroundColor(.customLightGrayColor)
                }
                Text(LocalizationKeys.app.localized())
                    .customText(fontName: .light, fontSize: 14, alignment: .leading)
                    .foregroundColor(.customLightGrayColor)
                Text(LocalizationKeys.sek500.localized())
                    .customText(fontName: .light, fontSize: 14, alignment: .leading)
                    .foregroundColor(.customLightGrayColor)
                Text(LocalizationKeys.paymentCash.localized())
                    .customText(fontName: .bold, fontSize: 16, fontWeight: .medium)
                    .foregroundColor(.customLightGrayColor)
                HStack(spacing: 20) {
                    Image(systemName: "phone")
                        .resizable()
                        .font(Font.system(size: 20).weight(.medium))
                        .foregroundColor(.black)
                        .frame(width: 20, height: 20)
                    Image(systemName: "message")
                        .resizable()
                        .foregroundColor(.black)
                        .frame(width: 20, height: 20)
                }
                HStack(spacing: 50) {
                    Text("Mika")
                        .customText(fontName: .bold, fontSize: 16, fontWeight: .medium)
                        .foregroundColor(.customLightGrayColor)
                    Image(systemName: "chevron.forward")
                        .frame(width: 20, height: 15)
                }
            }
            Spacer().frame(width: 10)
        }
        .padding(.horizontal, 30)
    }
}

struct BookAgainButton {
    static let font = Font.system(size: 17, weight: .bold, design: .default)
}
