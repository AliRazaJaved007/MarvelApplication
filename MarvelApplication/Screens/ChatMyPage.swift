//
//  ChatMyPage.swift
//  MarvelApplication
//
//  Created by Zain on 2024-04-03.
//

import SwiftUI

struct ChatMyPage: View {
    var body: some View {
        VStack{
            NavBarView(title: "MY PAGES")
            HeaderView()
            Spacer().frame(height: 20)
            MessageListView()
            Spacer()
            MessageSendView()
            Spacer()
        }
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
            TextField("Write Message", text: $msg)
                .border(Color.gray, width: 1)
                .cornerRadius(4.0)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding(.leading, 30)
            Button{
                
            }label: {
                Text("Send")
                    .font(.system(size: 15, weight: .medium, design: .default))
                    .foregroundColor(.gray)
                    .frame(width: 70, height: 50)
                    .padding(.trailing, 30)
            }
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
                        Text("Wed 23 Sep 15:34")
                            .font(.system(size: 12, weight: .light, design: .default))
                            .foregroundColor(.gray)
                            .padding(.leading, 25)
                    }
                    .frame(maxHeight: .infinity, alignment: .top)
                    .padding(.top, 10)
                    VStack(alignment: .leading){
                        Text(item)
                            .font(.system(size: 16, weight: .regular, design: .default))
                            .foregroundColor(.gray)
                            .lineLimit(nil)
                        
                        Text(" Etc./Daniella")
                            .font(.system(size: 16, weight: .regular, design: .default))
                            .foregroundColor(.gray)
                    }
                    .padding(.all, 10)
                    .background(Color(red: 239/255, green: 247/255, blue: 245/255))
                    .cornerRadius(8)
                }
                .listRowSeparator(.hidden)
            }
        }
        .listStyle(PlainListStyle())
    }
}
