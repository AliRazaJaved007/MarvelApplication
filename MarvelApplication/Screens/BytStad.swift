//
//  BytStad.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-04.
//

import SwiftUI

struct BytStad: View {
    let title = ["STOCKHOLM", "GOTHENBURG", "MALMO", "UPPSALA", "LINK PING", "VÄSTERÅS", "SPARA SOM FÖRVAL"]
    var body: some View {
        ZStack{
            VStack{
                NavBarView(title: "BYT STAD")
                Spacer().frame(height: 110)
                BodyListView(title: title, spacing: 50)
                Spacer()
            }
        }
    }
}

struct BytStad_Previews: PreviewProvider {
    static var previews: some View {
        BytStad()
    }
}
