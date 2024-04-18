//
//  MarvelApplicationApp.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-03.
//

import SwiftUI

@main
struct MarvelApplicationApp: App {
    init(){
            printFonts()
        }
        func printFonts(){
            let fontFamilyNames = UIFont.familyNames
            
            for familyNames in fontFamilyNames{
                print("--------")
                print("Family Name\(familyNames)")
                let names = UIFont.fontNames(forFamilyName: familyNames)
                print("font names \(names)")
            }
        }
    var body: some Scene {
        WindowGroup {
            HairTypeWithButton()
        }
    }
}
