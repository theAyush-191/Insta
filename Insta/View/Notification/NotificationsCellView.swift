//
//  NotificationsCellVIew.swift
//  Insta
//
//  Created by Ayush Singh on 02/02/26.
//

import SwiftUI
import Kingfisher

struct NotificationsCellView: View {
    @ObservedObject var viewModel:NotificationCellViewModel
    var isFollowed:Bool{
        return viewModel.notification.isFollowed ?? false
    }
    
    init(viewModel: NotificationCellViewModel) {
        self.viewModel = viewModel
//        self.isFollowing = isFollowing
    }
    

    
//    var isFoll
    
    var body: some View {
        HStack{
            
                NavigationLink{
                    if let user = viewModel.user{
                        ProfileView(user:user)
                    }
            }
            label:{
                ProfileImageView(size: 50, urlString: viewModel.notification.profileURL)
            }
        
            Text(viewModel.notification.name).font(.system(size: 14,weight: .bold)) +
            Text(" ") +
            Text(viewModel.notification.type.notificationMessage).font(.system(size: 14))
            
            Spacer()
            
            if viewModel.notification.type == .follow {
                Button(action:{
                    isFollowed ? viewModel.unfollow() : viewModel.follow()
                    
                }){
                    Text(isFollowed ? "Following" : "Follow").font(.system(size: 18,weight: .semibold)).padding(.horizontal,20).padding(.vertical,10).foregroundStyle(Color(isFollowed ? .black : .white)).frame(width: 100, height: 32).background(Color(isFollowed ? .gray : .systemBlue).opacity(isFollowed ? 0.4 : 1)).cornerRadius(8)
                }
            }
            else{
                if let post = viewModel.notification.post{
                    if let url = post.imageUrls.first{
                        NavigationLink{
                            FeedCellView(viewModel: FeedCellViewModel(post: post))
                        }
                        label:{
                            KFImage(URL(string:url)).resizable().scaledToFill()
                                .frame(width: 50, height: 50)
                                .clipShape(Rectangle())
                        }
                    }
                }
            }
        }.onAppear{
            viewModel.fetchUser()
        }

    }
}

//#Preview {
//    NotificationsCellView(isfollowed: .constant(true))
//}
