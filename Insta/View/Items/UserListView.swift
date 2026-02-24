//
//  UserListView.swift
//  Insta
//
//  Created by Ayush Singh on 02/02/26.
//

import SwiftUI

struct UserListView: View {
//    @State var otherAccount: Bool = false
    let users:[User]
    let title:String
    var body: some View {
        ScrollView{
            LazyVStack(spacing: 20){
                ForEach(users){ user in
                    NavigationLink(destination: ProfileView(user: user)) {
                        UserCellView(currentUser:user).padding(.horizontal,12)
                    }
                }
            }
        }.navigationTitle(title)
    }
}

//#Preview {
//    UserListView()
//}
