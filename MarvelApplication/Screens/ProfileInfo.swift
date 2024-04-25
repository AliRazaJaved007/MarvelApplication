//
//  ProfileInfo.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-18.
//

import SwiftUI

struct ProfileInfo: View {
    public var data = [LocalizationKeys.firstName.localized(),
                       LocalizationKeys.surname.localized(),
                       LocalizationKeys.emailCapital.localized(),
                       LocalizationKeys.mobile.localized() ]
    let imageWithData: [(String, String)] = [
        ("minus.square", LocalizationKeys.address.localized() )
    ]
    let place = [LocalizationKeys.place.localized()]
    public var streetAddress = LocalizationKeys.streetAddress.localized()
    public var postalCode = LocalizationKeys.postalCode.localized()
    var body: some View {
        ZStack{
            VStack{
                NavBarView(title: LocalizationKeys.myPages.localized())
                HeaderView()
                Spacer().frame(height: 20)
                imageView()
                Spacer().frame(height: 10)
                VStack{
                    DetailBodyView(data: data, imageWithData: imageWithData , firstData: streetAddress, secondData: postalCode)
                    PlaceView()
                    Spacer().frame(minHeight: 10, maxHeight: 100)
                    ChangePasswordView()
                }
                Spacer()
                BottomButtonsView()
            }
        }
        .navigationBarHidden(true)
        CustomTabbarView()
    }
}

struct ProfileInfo_Previews: PreviewProvider {
    static var previews: some View {
        ProfileInfo()
    }
}

struct DetailBodyView: View {
    @State private var streetAddress = ""
    @State private var postal = ""
    @State private var place = ""
    @State private var textFields: [String] = Array(repeating: "", count: 6)
    let data: [String]
    let imageWithData: [(String, String)]
    let firstData: String
    let secondData: String
    var body: some View {
        VStack{
            ForEach(data.indices, id: \.self) {index in
                VStack{
                    TextField("",
                              text: self.$textFields[index],
                              prompt: Text(self.data[index])
                        .foregroundColor(.customDarkGrayColor)
                    )
                    .padding(.horizontal, 30)
                    Divider()
                }
            }
            VStack{
                ForEach(imageWithData.indices, id: \.self) { index in
                    HStack {
                        Image(systemName: imageWithData[index].0)
                            .propIcons(width: 20, height: 20)
                        Spacer().frame(width: 20)
                        TextField("",
                                  text: self.$textFields[index],
                                  prompt: Text(imageWithData[index].1)
                            .foregroundColor(.customDarkGrayColor)
                        )
                        
                    }
                    .padding(.horizontal, 30)
                    Spacer().frame(height: 13)
                }
            }
            Divider()
            ZStack{
                HStack{
                    TextField("",
                              text: $streetAddress,
                              prompt: Text(firstData)
                        .foregroundColor(.customDarkGrayColor)
                    )
                    Divider().frame(height: 30)
                    TextField("",
                              text: $postal,
                              prompt: Text(secondData)
                        .foregroundColor(.customDarkGrayColor)
                    )
                }
            }
            .padding(.horizontal, 30)
            Divider()
            
        }
    }
}

struct ChangePasswordView: View {
    var body: some View {
        HStack{
            Text(LocalizationKeys.changePassword.localized())
                .customText(fontName: .medium, fontSize: 17, leftPadding: 33)
                .foregroundColor(.black)
            Spacer()
            NavigationLink(destination: PasswordMyPage()){
                Image(systemName: "chevron.forward")
                    .foregroundColor(.black)
                    .padding(.trailing, 20)
            }
        }
    }
}

struct PlaceView: View {
    @State private var place = ""
    var body: some View {
        HStack{
            TextField("",
                      text: $place,
                      prompt: Text(LocalizationKeys.place.localized())
                .foregroundColor(.customDarkGrayColor)
            )
        }
        .padding(.horizontal, 30)
    }
}

