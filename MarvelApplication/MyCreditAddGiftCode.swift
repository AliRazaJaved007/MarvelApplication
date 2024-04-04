//
//  MyCreditAddGiftCode.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-04.
//

import SwiftUI

struct MyCreditAddGiftCode: View {
    @State private var text: String = ""
    var body: some View {
        ZStack{
            BackgroundView(startColor: Color(red: 146/255, green: 146/255, blue: 146/255), endColor: Color(red: 230/255, green: 230/255, blue: 230/255))
            VStack(alignment: .leading){
                NavBarView(title: "MY PAGES")
                HeaderView()
                Spacer().frame(minHeight: 30, maxHeight: 60)
                Text("MY CREDITS")
                    .font(.custom("GraphikTrial-Semibold", size: 15))
                    .padding(.leading, 30)
                Spacer().frame(height: 20)
                MyCreditBodyView()
                Spacer().frame(minHeight: 20, maxHeight: 40)
                VStack(alignment: .leading){
                    Text("Add gift card")
                        .font(.custom("GraphikTrial-Light", size: 20))
                        .padding(.leading, 30)
                    Spacer().frame(height: 15)
                    Text("Enter the unique code in the box and add")
                        .font(.custom("GraphikTrial-Light", size: 13))
                        .padding(.leading, 30)
                    Spacer().frame(height: 20)
                    TextField("", text: $text)
                        .multilineTextAlignment(.center)
                        .frame(height: 64)
                        .border(Color.gray, width: 3)
                        .padding(.horizontal, 30)
                    Spacer().frame(height: 16)
                }
                Button {
                } label: {
                    ButtonView(buttonName: "Save", color: .black)
                        .padding(.leading, 30)
                }
                Spacer()
            }
        }
    }
}

struct MyCreditAddGiftCode_Previews: PreviewProvider {
    static var previews: some View {
        MyCreditAddGiftCode()
    }
}

struct MyCreditBodyView: View {
    struct CreditData: Identifiable {
        let id = UUID()
        let title: String
        let value: String
    }
    
    let data: [CreditData] = [
        CreditData(title: "SUM TOTAL", value: "2400 SEK"),
        CreditData(title: "Received by\nSumma", value: "Maria\n1200 SEK"),
        CreditData(title: "Received by\nSumma", value: "Maria\n1200 SEK")
    ]
    
    var body: some View {
        ForEach(data) { creditData in
            HStack(spacing: 20) {
                Text(creditData.title)
                    .font(.custom("GraphikTrial-Light", size: 16))
                    .padding(.leading, 25)
                Spacer()
                VStack(alignment: .leading){
                    Text(creditData.value)
                        .font(.custom("GraphikTrial-Light", size: 16))
                        .padding(.trailing, 25)
                }
                .frame(height: 65)
            }
            DullSeparator(opacity: Double(data.count - data.firstIndex(where: { $0.id == creditData.id })!) / Double(data.count))
        }
    }
}

struct DullSeparator: View {
    let opacity: Double
    
    var body: some View {
        Rectangle()
            .fill(Color.white.opacity(opacity))
            .frame(height: 1.5)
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
