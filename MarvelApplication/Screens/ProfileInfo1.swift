//
//  ProfileInfo1.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-04.
//

import SwiftUI

struct ProfileInfo1: View {
    public var data = ["First name", "Surname", "E-mail", "Mobile"]
    let imageWithData: [(String, String)] = [
            ("minus.square", "Address" )
        ]
    let place = ["Place"]
    public var streetAddress = "StreetAddress"
    public var postalCode = "PostalCode"
    var body: some View {
        ZStack{
            BackgroundView(startColor: Color(red: 255/255, green: 255/255, blue: 255/255), endColor: Color(red: 255/255, green: 255/255, blue: 255/255))
            VStack{
                NavBarView(title: "MY PAGES")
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
        CustomTabbarView()
    }
}

struct ProfileInfo1_Previews: PreviewProvider {
    static var previews: some View {
        ProfileInfo1()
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
                        .foregroundColor(Color.customDarkGrayColor)
                    )
                    .padding(.horizontal, 30)
                    Divider()
                }
            }
            VStack{
                ForEach(imageWithData.indices, id: \.self) { index in
                    HStack {
                        Image(systemName: imageWithData[index].0)
                            .resizable()
                            .foregroundColor(.black)
                            .frame(width: 20, height: 20)
                        Spacer().frame(width: 20)
                        TextField("",
                                  text: self.$textFields[index],
                                  prompt: Text(imageWithData[index].1)
                            .foregroundColor(Color.customDarkGrayColor)
                        )
                        
                    }
                    .padding(.horizontal, 30)
                    Spacer().frame(height: 20)
                }
            }
            Divider()
            ZStack{
                HStack{
                    TextField("",
                              text: $streetAddress,
                              prompt: Text(firstData)
                        .foregroundColor(Color.customDarkGrayColor)
                    )
                    Divider().frame(height: 30)
                    TextField("",
                              text: $postal,
                              prompt: Text(secondData)
                        .foregroundColor(Color.customDarkGrayColor)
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
            Text("Change Password")
                .customText(fontName: "GraphikTrial-Medium", fontSize: 17)
                .foregroundColor(Color.customDarkGrayColor)
                .frame(height: 48)
                .padding(.leading, 33)
            Spacer()
            Image(systemName: "chevron.forward")
                .padding(.trailing, 20)
        }
    }
}

struct PlaceView: View {
    @State private var place = ""
    var body: some View {
        HStack{
            TextField("",
                      text: $place,
                      prompt: Text("Place")
                .foregroundColor(Color.customDarkGrayColor)
            )
        }
        .padding(.horizontal, 30)
    }
}
