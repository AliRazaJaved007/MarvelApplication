//
//  TextField.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-16.
//

import SwiftUI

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

struct CustomTextField: TextFieldStyle {
    func _body(configuration: TextField<_Label>) -> some View {
        configuration
            .font(.custom("GraphikTrial-Regular", size: 24))
            .cornerRadius(8)
            .padding()
            .frame(height: 50)
            .background(Color.customTextFieldColor)
    }
}
