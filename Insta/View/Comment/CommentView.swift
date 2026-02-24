//
//  CommentView.swift
//  Insta
//
//  Created by Ayush Singh on 17/02/26.
//

import SwiftUI
import Combine

struct CommentView: View {
    
    @State var comment:String = ""
    
    @StateObject var viewModel: CommentViewModel

//    private let post:Post
    
    init(post: Post) {
        _viewModel = StateObject(wrappedValue: CommentViewModel(post: post))
    }
    
    var body: some View {
        
        VStack {
            
            // MARK: - Comment List
            ScrollView {
                LazyVStack(alignment: .leading, spacing: 18) {
                    
                    ForEach(viewModel.comments){comment in
                        CommentRowView(comment:comment)
//                        print(comment.commentText)

                    }
                }
                .padding(.top)
            }
            
            
            Divider()
            
            
            // MARK: - Bottom Input Bar
            HStack {
                
                TextField("Add a comment...", text: $comment)
                    .textFieldStyle(.plain)
                
                Button {
                    uploadComment()
                } label: {
                    Text("Post")
                        .bold()
                        .foregroundStyle(.blue)
                }.disabled(comment.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            }
            .padding()
        }
        .navigationTitle("Comments")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear(){
            viewModel.fetchComment()
        }
    }
    
    func uploadComment(){
        viewModel.UploadComment(with: comment)
        comment = ""
    }
    
}

//#Preview {
//    CommentView()
//}
