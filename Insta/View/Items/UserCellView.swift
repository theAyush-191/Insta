//
//  UserCellView.swift
//  Insta
//
//  Created by Ayush Singh on 02/02/26.
//

import SwiftUI

struct UserCellView: View {
    
    let currentUser:User
    
    var body: some View {
        HStack(spacing:14){
            ProfileImageView(size: 60, urlString: currentUser.profileURL)
            
            VStack(alignment: .leading){
                Text(currentUser.username).font(.system(size: 18,weight: .bold)).foregroundStyle(.black)
                Text(currentUser.name).foregroundStyle(.gray)
            }
            Spacer()
        }
    }
}

//#Preview {
//    UserCellView()
//}
