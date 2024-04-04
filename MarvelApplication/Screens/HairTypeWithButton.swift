//
//  HairTypeWithButton.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-04.
//

import SwiftUI

struct HairTypeWithButton: View {
    var body: some View {
        ZStack{
            BackgroundView(startColor: Color(red: 255/255, green: 255/255, blue: 255/255), endColor: Color(red: 255/255, green: 255/255, blue: 255/255))
            VStack(alignment: .leading){
                NavBarView(title: "MY PAGES")
                HeaderView()
                Spacer().frame(height: 8)
                AutoSliderView()
                Spacer().frame(height: 50)
                HairTypeView()
                Spacer()
                Button {
                } label: {
                    ButtonView(buttonName: "SAVE SETTINGS", color: .black)
                }
                .padding(.horizontal, 25)
                Spacer().frame(height: 20)
            }
        }
    }
}

struct HairTypeWithButton_Previews: PreviewProvider {
    static var previews: some View {
        HairTypeWithButton()
    }
}

struct AutoSliderView: View {
    let images = ["imageMap", "imageMap", "imageMap", "imageMap"]
    @State private var currentIndex = 0
    let timer = Timer.publish(every: 2, on: .main, in: .common).autoconnect()
    var body: some View {
        HStack{
            VStack(alignment: .leading){
                Image(systemName: "info.circle")
                    .resizable()
                    .frame(width: 30, height: 30)
                Spacer().frame(height: 80)
                Text("CHOOSE HAIR LENGTH")
                    .modifier(CustomTextStyle(
                        fontName: "GraphikTrial-Bold",
                        fontSize: 15,
                        weight: .regular,
                        lineSpacing: 13.2,
                        kerning: -0.222666666,
                        align: .leading))
                    .foregroundColor(Color(UIColor(red: 131/255, green: 117/255, blue: 117/255, alpha: 1)))
            }
            Spacer()
            VStack {
                Spacer().frame(height: 20)
                Image(images[currentIndex])
                    .resizable()
                    .scaledToFit()
                    .frame(width: 67, height: 67)
                Spacer().frame(height: 15)
                HStack {
                    ForEach(images.indices, id: \.self) { index in
                        Circle()
                            .frame(width: 8, height: 8)
                            .foregroundColor(index == self.currentIndex ? .black : .gray)
                    }
                }
                .padding(.bottom, 20)
            }
            .padding(.top, 20)
            .onReceive(timer) { _ in
                self.currentIndex = (self.currentIndex + 1) % self.images.count
            }
        }
        .padding(.horizontal, 25)
    }
}

struct CheckListView: View {
    @State private var isCheckedArray: [Bool] = Array(repeating: false, count: 7)
    let arrayOfArrays: [[String]] = [["STRAIGHT", "WAVY", "CURLY", "CURLY"],
    ["THIN", "MEDIUM", "FULL"]]
    var body: some View {
        VStack {
            ForEach(arrayOfArrays.indices, id: \.self) { index in
                HStack {
                    ForEach(self.arrayOfArrays[index].indices, id: \.self) { innerIndex in
                        Button(action: {
                            self.isCheckedArray[self.getIndex(for: index, innerIndex: innerIndex)] = !self.isCheckedArray[self.getIndex(for: index, innerIndex: innerIndex)]
                        }) {
                            HStack {
                                Text(self.arrayOfArrays[index][innerIndex])
                                    .modifier(CustomTextStyle(
                                        fontName: "Graphik-Thin-Thin",
                                        fontSize: 12,
                                        weight: .regular,
                                        lineSpacing: 6,
                                        kerning: 0.2,
                                        align: .center))
                                    .foregroundColor(Color(UIColor(red: 75/255, green: 74/255, blue: 74/255, alpha: 1)))
                                //Spacer().frame(width: 5)
                                
                                if self.isCheckedArray[self.getIndex(for: index, innerIndex: innerIndex)] {
                                    Image(systemName: "checkmark")
                                        .resizable()
                                        .foregroundColor(.black)
                                        .frame(width: 10, height: 10)
                                }
                                Spacer()
                            }
                        }
                    }
                }
                Spacer().frame(height: 15)
            }
        }
    }
    private func getIndex(for outerIndex: Int, innerIndex: Int) -> Int {
        var index = 0
        for i in 0..<outerIndex {
            index += arrayOfArrays[i].count
        }
        index += innerIndex
        return index
    }
}

struct HairTypeView: View {
    var body: some View {
        VStack(alignment: .leading){
            Text("HAIR TYPE")
                .font(.custom("GraphikTrial-Semibold", size: 15))
            Spacer().frame(height: 20)
            Divider()
            Spacer().frame(height: 35)
            CheckListView()
        }
        .padding(.leading, 25)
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
