//
//  ExtTextField.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-24.
//

import SwiftUI

extension TextField {
    func propTextField(padding: CGFloat) -> some View {
        return self
            .border(Color.gray, width: 1)
            .cornerRadius(4.0)
            .textFieldStyle(RoundedBorderTextFieldStyle())
            .padding(.leading, padding)
    }
}

extension TextField where Label == Text {
    func customTextFieldStyle() -> some View {
        self.textFieldStyle(CustomTextField())
    }
}
