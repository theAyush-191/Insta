//
//  FeedView.swift
//  Insta
//
//  Created by Ayush Singh on 31/01/26.
//

import SwiftUI

struct FeedView: View {
    @EnvironmentObject var viewModal:AuthViewModal
    
    @StateObject var postViewModel=PostViewModel()
    
//    var postId:String?
    
    var body: some View {
        ScrollView{
            VStack(spacing:10){
                HStack{
                    NavigationLink(destination:UploadPostView()){
                        Image(systemName:"plus").resizable().frame(width:25,height: 25).padding(.horizontal,15)
                    }.tint(.black)
                    
                    Spacer()
                    Text("Instagram")
                        .font(.custom("FONTSPRINGDEMO-BlueVinylRegular", size: 35))
                    Spacer()
                    
                    NavigationLink{
                        NotificationsView()
                    }
                    label:{
                        Image(systemName:"heart").resizable().frame(width:25,height: 25).padding(.horizontal,15)
                    }.tint(.black)
                    
                }
                LazyVStack{
                    ForEach(postViewModel.posts){post in
                        FeedCellView(viewModel: FeedCellViewModel(post: post))
                    }
                }
            }
        }.task{

                await postViewModel.fetchPosts()

        }.navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text("Feed").font(.title).bold()
            }
        }
    }
}

#Preview {
    FeedView()
}
