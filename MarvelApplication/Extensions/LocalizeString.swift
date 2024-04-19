//
//  LocalizeString.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-18.
//

import SwiftUI

extension String {
    func localized(comment: String = "") -> String {
        return NSLocalizedString(self, comment: comment)
    }
}

//NavBarView(title: LocalizationKeys.myPages.localized())

