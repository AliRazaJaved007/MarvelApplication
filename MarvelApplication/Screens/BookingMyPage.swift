//
//  BookingMyPage.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-03.
//

import SwiftUI

struct BookingMyPage: View {
    var body: some View {
            VStack {
                Spacer().frame(height: 20)
                NavBarView(title: NSLocalizedString("MY_PAGES", comment: ""))
                HeaderView()
                Spacer().frame(height: 50)
                MiddleBodyView(
                    title: NSLocalizedString("ACRYLIC_NAILS_WITH_WHITE_TIPS", comment: ""),
                    subTitle: NSLocalizedString("FIVE_FIVE_NAILS", comment: ""),
                    code: NSLocalizedString("ADDRESS_CODE", comment: ""),
                    address: NSLocalizedString("ADDRESS", comment: "")
                )
                Spacer().frame(height: 50)
                BottomBodyView()
                Spacer().frame(minHeight: 60, maxHeight: 100)
                Button(NSLocalizedString("BOOK_AGAIN", comment: "")) {
                }
                .font(BookAgainButton.font)
                .foregroundColor(.black)
                Spacer()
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
                Text(NSLocalizedString("START", comment: ""))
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
                Text(NSLocalizedString("RESERVATION", comment: ""))
                    .customText(fontName: .light, fontSize: 14, alignment: .leading)
                    .foregroundColor(.customLightGrayColor)
                Text(NSLocalizedString("COST_OF_BOOKING", comment: ""))
                    .customText(fontName: .light, fontSize: 14, alignment: .leading)
                    .foregroundColor(.customLightGrayColor)
                Text(NSLocalizedString("PAYMENT_METHODS", comment: ""))
                    .customText(fontName: .light, fontSize: 14, alignment: .leading)
                    .foregroundColor(.customLightGrayColor)
                Text("+46 8 4114711")
                    .customText(fontName: .bold, fontSize: 16, fontWeight: .medium)
                    .foregroundColor(.customDarkGrayColor)
                Text(NSLocalizedString("PRACTITIONER", comment: ""))
                    .customText(fontName: .light, fontSize: 14, alignment: .leading)
                    .foregroundColor(.customLightGrayColor)
            }
            Spacer()
            VStack(alignment: .leading, spacing: 18) {
                Text(NSLocalizedString("CLEAR", comment: ""))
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
                Text(NSLocalizedString("BA_APP", comment: ""))
                    .customText(fontName: .light, fontSize: 14, alignment: .leading)
                    .foregroundColor(.customLightGrayColor)
                Text(NSLocalizedString("SEK_550", comment: ""))
                    .customText(fontName: .light, fontSize: 14, alignment: .leading)
                    .foregroundColor(.customLightGrayColor)
                Text(NSLocalizedString("CASH_PAYMENT", comment: ""))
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
