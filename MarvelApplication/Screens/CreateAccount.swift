//
//  CreateAccount.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-18.
//

import SwiftUI

struct CreateAccount: View {
    public var data = [LocalizationKeys.emailCapital.localized(),
                       LocalizationKeys.mobileNumber.localized(),
                       LocalizationKeys.password.localized(),
                       LocalizationKeys.confirmPassword.localized()]
    var body: some View {
        NavigationStack{
            ZStack{
                VStack{
                    Spacer().frame(maxHeight: 130)
                    VStack{
                        NameTextFieldView()
                        HorizontalLine(height: 2)
                        TextFieldBodyView(place: data, count: 4)
                        Spacer().frame(maxHeight: 70)
                        CheckmarkBodyView()
                        Spacer().frame(maxHeight: 50)
                        DescriptionBodyView()
                    }
                    Spacer().frame(height: 20)
                    NavigationLink(destination: SignIn()){
                        ButtonView(buttonName: LocalizationKeys.createAccount.localized() , color: .black){
                        }
                    }
                    Spacer().frame(height: 20)
                }
                .padding(.horizontal, 30)
            }
            .navigationBarHidden(true)
        }
    }
}

struct CreateAccount_Previews: PreviewProvider {
    static var previews: some View {
        CreateAccount()
    }
}

struct TextFieldBodyView: View {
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
                          prompt: Text(LocalizationKeys.firstNameCapital.localized())
                    .foregroundColor(.customNormalGrayColor)
                )
                TextField("",
                          text: $surName,
                          prompt: Text(LocalizationKeys.surname.localized())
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
            Text(LocalizationKeys.termsOfUse.localized())
            Image(systemName: "checkmark")
                .propIcons(width: 24, height: 24)
                .padding(.all, 10)
                .border(.black, width: 1)
        }
    }
}

struct DescriptionBodyView: View {
    var body: some View {
        Text(LocalizationKeys.accountCreationDescription.localized())
            .customText(fontName: .regular , fontSize: 14, alignment: .center)
            .foregroundColor(.customGrayColor)
    }
}
