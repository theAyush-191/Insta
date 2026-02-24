//
//  PostGridView.swift
//  Insta
//
//  Created by Ayush Singh on 02/02/26.
//

import SwiftUI
import Kingfisher

struct PostGridView: View {
    var items = Array(repeating:GridItem(.flexible()),count: 3)
    
    @ObservedObject var viewModel:PostViewModel
//    var profileGrid:Bool
//    
//    var uid:String?
    
    var body: some View {
        GeometryReader { geo in
        LazyVGrid(columns: items,spacing: 2) {
            ForEach(viewModel.posts){post in
                        
                            let width = geo.size.width/3
                
                NavigationLink {
                    FeedCellView(viewModel: FeedCellViewModel(post: post))
                } label: {
                    GridCell(post: post)
                    
                    
                }

                        }
                    }
        }.task {
            guard let id = viewModel.posts.first?.ownerId else {return}
            await viewModel.fetchPostsForUser(uid: id)
        }
        
    }
}

//#Preview {
//    PostGridView()
//}
