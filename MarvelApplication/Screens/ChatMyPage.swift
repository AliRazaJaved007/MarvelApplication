//
//  ChatMyPage.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-03.
//

import SwiftUI

struct ChatMyPage: View {
    var body: some View {
        ZStack {
            VStack{
                NavBarView(title: LocalizationKeys.myPages.localized())
                HeaderView()
                Spacer().frame(height: 20)
                MessageListView()
                Spacer()
                MessageSendView()
                Spacer()
            }
        }
        .navigationBarHidden(true)
        CustomTabbarView()
    }
}

struct ChatMyPage_Previews: PreviewProvider {
    static var previews: some View {
        ChatMyPage()
    }
}

struct MessageSendView: View {
    @State private var msg = ""
    var body: some View {
        HStack {
            TextField(LocalizationKeys.writeMessage.localized(), text: $msg)
                .propTextField(padding: 25)
            SendButton(buttonName: "Send", width: 80, height: 50, onClick: {})
        }
    }
}

struct MessageListView: View {
    @State private var message = messageName
    var body: some View {
        List{
            ForEach(message, id: \.self) { item in
                HStack( spacing: 15){
                    VStack(){
                        Text(LocalizationKeys.messageDate.localized())
                            .customText(fontName: .thin, fontSize: 12, leftPadding: 25)
                            .foregroundColor(.customGrayColor)
                    }
                    .frame(maxHeight: .infinity, alignment: .top)
                    .padding(.top, 10)
                    VStack(alignment: .leading){
                        Text(LocalizationKeys.defaultMessage.localized())
                            .customText(fontName: .regular, fontSize: 15, fontWeight: .regular)
                            .foregroundColor(.customGrayColor)
                        Spacer().frame(height: 5)
                        Text(LocalizationKeys.senderName.localized())
                            .customText(fontName: .regular, fontSize: 15, fontWeight: .regular)
                            .foregroundColor(.customGrayColor)
                    }
                    .padding(.all, 10)
                    .background(Color.customChatTextBGColor)
                    .cornerRadius(8)
                }
                .listRowSeparator(.hidden)
            }
        }
        .listStyle(PlainListStyle())
    }
}

struct SendButton: View {
    var buttonName: String
    var width: CGFloat
    var height: CGFloat
    var onClick: () -> Void
    
    var body: some View {
        Text(buttonName)
            .customText(fontName: .medium, fontSize: 16)
            .foregroundColor(.gray)
            .frame(width: width, height: height)
            .onTapGesture {
                onClick()
            }
    }
}
