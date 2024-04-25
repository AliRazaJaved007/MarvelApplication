//
//  BytStad.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-04.
//

import SwiftUI

struct BytStad: View {
    let title = [LocalizationKeys.stockholm.localized(),
                 LocalizationKeys.gothenburg.localized(),
                 LocalizationKeys.malmo.localized(),
                 LocalizationKeys.uppsala.localized(),
                 LocalizationKeys.linkoping.localized(),
                 LocalizationKeys.vasteras.localized(),
                 LocalizationKeys.saveAsDefault.localized()]
    var body: some View {
        ZStack{
            VStack{
                NavBarView(title: LocalizationKeys.bytStad.localized())
                Spacer().frame(height: 110)
                BodyListView(title: title, spacing: 50)
                Spacer()
            }
            .navigationBarHidden(true)
        }
    }
}

struct BytStad_Previews: PreviewProvider {
    static var previews: some View {
        BytStad()
    }
}
