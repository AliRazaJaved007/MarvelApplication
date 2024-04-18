//
//  CreateAccount.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-18.
//

import SwiftUI

struct CreateAccount: View {
    public var data = ["E-MAIL", "Mobile NUMBER", "PASSWORD", "CONFIRM PASSWORD"]
    var body: some View {
        ZStack{
            VStack{
                Spacer().frame(maxHeight: 130)
                VStack{
                    NameTextFieldView()
                    HorizontalLine(height: 2)
                    SevenFourTextFieldView(place: data, count: 4)
                    Spacer().frame(maxHeight: 70)
                    CheckmarkBodyView()
                    Spacer().frame(maxHeight: 50)
                    DescriptionBodyView()
                }
                Spacer().frame(height: 20)
                ButtonView(buttonName: "CREATE ACCOUNT", color: .black){
                }
                Spacer().frame(height: 20)
            }
            .padding(.horizontal, 30)
        }
    }
}

struct CreateAccount_Previews: PreviewProvider {
    static var previews: some View {
        CreateAccount()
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
                    .foregroundColor(.customNormalGrayColor)
                )
                .frame(height: 40)
                HorizontalLine(height: 2)
            }
        }
    }
}

struct NameTextFieldView: View {
    @State private var firstName = ""
    @State private var surName = ""
    var body: some View {
        ZStack{
            HStack{
                TextField("",
                          text: $firstName,
                          prompt: Text("FIRSTNAME")
                    .foregroundColor(.customNormalGrayColor)
                )
                TextField("",
                          text: $surName,
                          prompt: Text("SURNAME")
                    .foregroundColor(.customNormalGrayColor)
                )
            }
        }
        .frame(height: 40)
    }
}

struct CheckmarkBodyView: View {
    var body: some View {
        HStack{
            Text("I Have Read And Agree To The Terms Of Use")
            Image(systemName: "checkmark")
                .propIcons(width: 24, height: 24)
                .padding(.all, 10)
                .border(.black, width: 1)
        }
    }
}

struct DescriptionBodyView: View {
    var body: some View {
        Text("Create an account and get access to STYLEFINDER's handpicked range of qualified beauty therapist in your city.")
            .customText(fontName: .regular , fontSize: 14, alignment: .center)
            .foregroundColor(.customGrayColor)
    }
}
