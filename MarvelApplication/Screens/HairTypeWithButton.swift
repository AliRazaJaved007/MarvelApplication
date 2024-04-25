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
            VStack(alignment: .leading){
                NavBarView(title: LocalizationKeys.myPages.localized())
                HeaderView()
                Spacer().frame(height: 8)
                AutoSliderView()
                Spacer().frame(height: 50)
                HairTypeView()
                Spacer()
                NavigationLink(destination: HairTypeWithNote()) {
                    ButtonView(buttonName: LocalizationKeys.saveSettings.localized(), color: .black){
                    }
                }
                .padding(.horizontal, 25)
                Spacer().frame(height: 20)
            }
            .navigationBarHidden(true)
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
                    .propIcons(width: 30, height: 30)
                Spacer().frame(height: 80)
                Text(LocalizationKeys.chooseHairLength.localized())
                    .customText(fontName: .bold, fontSize: 15)
                    .foregroundColor(.customGrayColor)
            }
            Spacer()
            VStack {
                Spacer().frame(height: 20)
                Image(images[currentIndex])
                    .propImage(width: 67, height: 67)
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
        .padding(.horizontal, 22)
    }
}

struct CheckListView: View {
    @State private var isCheckedArray: [Bool] = Array(repeating: false, count: 7)
    let HairStyleVarieties: [[String]] = [[LocalizationKeys.straight.localized(), LocalizationKeys.wavy.localized(), LocalizationKeys.curly.localized(), LocalizationKeys.curly.localized()],
                                          [LocalizationKeys.thin.localized(), LocalizationKeys.medium.localized(), LocalizationKeys.full.localized()]]
    var body: some View {
        VStack {
            ForEach(HairStyleVarieties.indices, id: \.self) { index in
                HStack(spacing: 0) {
                    ForEach(self.HairStyleVarieties[index].indices, id: \.self) { innerIndex in
                        Button(action: {
                            self.isCheckedArray[self.getIndex(for: index, innerIndex: innerIndex)] = !self.isCheckedArray[self.getIndex(for: index, innerIndex: innerIndex)]
                        }) {
                            HStack(spacing: 0) {
                                Text(self.HairStyleVarieties[index][innerIndex])
                                    .customText(fontName: .thin, fontSize: 12)
                                    .foregroundColor(.customHairTypesColor)
                                if self.isCheckedArray[self.getIndex(for: index, innerIndex: innerIndex)] {
                                    Image(systemName: "checkmark")
                                        .propIcons(width: 10, height: 10, foregroundColor: .black)
                                }
                                Spacer()
                            }
                        }
                    }
                }
                .padding(.horizontal, 25)
                Spacer().frame(height: 15)
            }
        }
    }

    private func getIndex(for outerIndex: Int, innerIndex: Int) -> Int {
        var index = 0
        for i in 0..<outerIndex {
            index += HairStyleVarieties[i].count
        }
        index += innerIndex
        return index
    }
}

struct HairTypeView: View {
    var body: some View {
        VStack(alignment: .leading){
            Text(LocalizationKeys.hairType.localized())
                .customText(fontName: .semibold, fontSize: 15, fontWeight: .medium, leftPadding: 25)
            Spacer().frame(height: 20)
            Divider()
            Spacer().frame(height: 35)
            CheckListView()
        }
    }
}
