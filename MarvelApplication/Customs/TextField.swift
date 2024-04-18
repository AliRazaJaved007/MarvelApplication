//
//  TextField.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-16.
//

import SwiftUI

//struct CustomTextFieldStyle: TextFieldStyle {
//    let fontName: String
//    let fontSize: CGFloat
//
//    init(fontName: String, fontSize: CGFloat) {
//        self.fontName = fontName
//        self.fontSize = fontSize
//    }
//
//    func _body(configuration: TextField<Self._Label>) -> some View {
//        configuration
//            .font(.custom(fontName, size: fontSize))
//            .foregroundColor(.black)
//            .multilineTextAlignment(.leading)
//            .lineLimit(1)
//            .textFieldStyle(RoundedBorderTextFieldStyle())
//    }
//}

struct TextFieldWithProperties: View {
    let padding: CGFloat
    let placeholder: String
    @Binding var text: String
    
    var body: some View {
        TextField(placeholder, text: $text)
            .border(Color.gray, width: 1)
            .cornerRadius(4.0)
            .textFieldStyle(RoundedBorderTextFieldStyle())
            .padding(.leading, padding)
    }
}

extension TextField {
    func propTextField(padding: CGFloat) -> some View {
        return self
            .border(Color.gray, width: 1)
            .cornerRadius(4.0)
            .textFieldStyle(RoundedBorderTextFieldStyle())
            .padding(.leading, padding)
    }
}
