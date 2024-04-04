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
            ("minus", "Address" )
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
                        .foregroundColor(Color(UIColor(red: 109/255, green: 110/255, blue: 112/255, alpha: 1)))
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
                            .foregroundColor(Color(UIColor(red: 109/255, green: 110/255, blue: 112/255, alpha: 1)))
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
                        .foregroundColor(Color(UIColor(red: 109/255, green: 110/255, blue: 112/255, alpha: 1)))
                    )
                    Divider().frame(height: 30)
                    TextField("",
                              text: $postal,
                              prompt: Text(secondData)
                        .foregroundColor(Color(UIColor(red: 109/255, green: 110/255, blue: 112/255, alpha: 1)))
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
                .modifier(CustomTextStyle(
                    fontName: "GraphikTrial-Medium",
                    fontSize: 17,
                    weight: .regular,
                    lineSpacing: 13,
                    kerning: 0.06,
                    align: .leading))
                .foregroundColor(Color(UIColor(red: 80/255, green: 80/255, blue: 80/255, alpha: 1)))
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
                .foregroundColor(Color(UIColor(red: 109/255, green: 110/255, blue: 112/255, alpha: 1)))
            )
        }
        .padding(.horizontal, 30)
    }
}

struct imageView: View {
    var body: some View {
        HStack{
            Image(systemName: "camera.fill")
                .resizable()
                .font(Font.system(size: 20).weight(.medium))
                .foregroundColor(Color(red: 147/255, green: 147/255, blue: 147/255))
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

struct BottomButtonsView: View {
    var body: some View {
        HStack(){
            //Spacer()
            Button{
            } label: {
                Text("ABOUT ME")
                    .font(.system(size: 13, weight: .regular, design: .default))
                    .foregroundColor(.black)
                    .frame(minHeight: 30)
            }
            Spacer()
            Button{
            } label: {
                Text("VALUE CREDITS")
                    .font(.system(size: 13, weight: .regular, design: .default))
                    .foregroundColor(.black)
                    .frame(minHeight: 30)
            }
            Spacer()
            Button{
            } label: {
                Text("GIFT CARDS")
                    .font(.system(size: 13, weight: .regular, design: .default))
                    .foregroundColor(.black)
                    .frame(minHeight: 30)
            }
        }
        .padding(.horizontal, 40)
        .frame(height: 45)
        .background(Color(red: 239/255, green: 247/255, blue: 245/255))
    }
}
