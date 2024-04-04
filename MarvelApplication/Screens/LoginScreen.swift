//
//  LoginScreen.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-04.
//

import SwiftUI

struct LoginScreen: View {
    public var data = ["E-MAIL", "PASSWORD"]
    var body: some View {
        ZStack{
            VStack{
                NavBarView(title: "LOGIN")
                Spacer()
                SevenFourTextFieldView( place: data, count: 2)
                HStack{
                    Spacer()
                    Text("Forgot password?")
                        .modifier(CustomTextStyle(
                            fontName: "GraphikTrial-Thin",
                            fontSize: 16,
                            weight: .medium,
                            lineSpacing: 8.6,
                            kerning: 0.03,
                            align: .trailing))
                    .foregroundColor(Color(UIColor(red: 131/255, green: 117/255, blue: 117/255, alpha: 1)))
                }
                Spacer()
                Button {
                } label: {
                    ButtonView(buttonName: "SIGN IN", color: .black)
                }
                Spacer().frame(height: 30)
                Button {
                } label: {
                    ButtonView(buttonName: "CREATE ACCOUNT", color: .black)
                }
                Spacer().frame(height: 35)
            }
            .padding(.horizontal, 33)
            
        }
    }
}

struct LoginScreen_Previews: PreviewProvider {
    static var previews: some View {
        LoginScreen()
    }
}

struct SevenFourTextFieldView: View {
    @State private var placeInput = ""
        let place: [String]
        let count: Int
        @State private var textFields: [String]
        
        init(place: [String], count: Int) {
            self.place = place
            self.count = count
            _textFields = State(initialValue: Array(repeating: "", count: count))
        }
    var body: some View {
        ForEach(place.indices, id: \.self) {index in
            VStack{
                TextField("",
                          text: self.$textFields[index],
                          prompt: Text(self.place[index])
                    .foregroundColor(Color(UIColor(red: 109/255, green: 110/255, blue: 112/255, alpha: 1)))
                )
                .frame(height: 40)
                Rectangle()
                    .frame( height: 1)
                    .foregroundColor(Color.gray)
            }
        }
    }
}
