//
//  CreateAccount.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-04.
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
                    Rectangle()
                        .frame( height: 2)
                        .foregroundColor(Color.gray)
                    SevenFourTextFieldView( place: data, count: 4)
                    Spacer().frame(maxHeight: 70)
                    CheckmarkBodyView()
                    Spacer().frame(maxHeight: 50)
                    DescriptionBodyView()
                }
                Spacer().frame(height: 20)
                Button {
                } label: {
                    ButtonView(buttonName: "CREATE ACCOUNT", color: .black)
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
                    .foregroundColor(Color(UIColor(red: 109/255, green: 110/255, blue: 112/255, alpha: 1)))
                )
                .frame(height: 40)
                Rectangle()
                    .frame( height: 2)
                    .foregroundColor(Color.gray)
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
                    .foregroundColor(Color(UIColor(red: 109/255, green: 110/255, blue: 112/255, alpha: 1)))
                )
                TextField("",
                          text: $surName,
                          prompt: Text("SURNAME")
                    .foregroundColor(Color(UIColor(red: 109/255, green: 110/255, blue: 112/255, alpha: 1)))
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
                .resizable()
                .frame(width: 24, height: 24)
                .padding(.all, 10)
                .border(.black, width: 1)
            
        }
    }
}

struct DescriptionBodyView: View {
    var body: some View {
        Text("Create an account and get access to STYLEFINDER's handpicked range of qualified beauty therapist in your city.")
            .modifier(CustomTextStyle(
                fontName: "GraphikTrial-Regular",
                fontSize: 14,
                weight: .regular,
                lineSpacing: 7,
                kerning: -0.222666666,
                align: .center))
            .foregroundColor(Color(UIColor(red: 131/255, green: 117/255, blue: 117/255, alpha: 1)))
    }
}

struct ButtonView: View {
    var buttonName: String
    var color: Color
    var body: some View {
        Text(buttonName)
            .font(.system(size: 20, weight: .medium, design: .default))
            .foregroundColor(.white)
            .frame(width: 330, height: 70)
            .background(color)
    }
}
