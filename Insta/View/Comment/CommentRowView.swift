//
//  CommentRowView.swift
//  Insta
//
//  Created by Ayush Singh on 17/02/26.
//

//
//  CommentRowView.swift
//  Insta
//

import SwiftUI
import Kingfisher
//internal import FirebaseCore

struct CommentRowView: View {
    
    let comment : Comment
    
    var body: some View {
        
        HStack(alignment: .top, spacing: 12) {
            
            // MARK: - Profile Image
            if let url = URL(string: comment.profileURL) {
                KFImage(url)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 36, height: 36)
                    .clipShape(Circle())
            }
            
            
            VStack(alignment: .leading, spacing: 4) {
                
                // Username + Comment
                (Text(comment.username).bold()
                 + Text(" ")
                 + Text(comment.commentText))
                    .font(.system(size: 14))
                
                
                // Timestamp
                Text("2m")
                    .font(.system(size: 12))
                    .foregroundStyle(.gray)
            }
            
            Spacer()
        }
        .padding(.horizontal)
    }
}
