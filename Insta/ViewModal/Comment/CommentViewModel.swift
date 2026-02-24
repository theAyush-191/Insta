//
//  CommentViewModel.swift
//  Insta
//
//  Created by Ayush Singh on 19/02/26.
//
import SwiftUI
import Foundation
import FirebaseAuth
import Combine
//internal import FirebaseCore
import FirebaseFirestore

@MainActor
class CommentViewModel:ObservableObject{
    
    private let post:Post
    
    @Published var comments:[Comment]=[]
    
    init(post: Post) {

        self.post = post
//        fetchComment()
    }
    
    func UploadComment(with comment:String){
        guard let currentUser=Auth.auth().currentUser else{return}
        
        guard let postId = post.id else {
            print("no postId for comment")
            return}
        
        Task{do{
            guard let user = try await UserService.fetchUser(with: currentUser.uid) else {return}
            
            let data : [String:Any]=[
                "username":user.username,
                "profileURL":user.profileURL,
                "uid":user.id,
                "postOwnerUid":post.ownerId,
                "commentText":comment,
                "timestamp":Timestamp(date: Date())
            ]
            
            Post_Collection.document(postId).collection("post-comments").addDocument(data: data){ error in
                
                print(error?.localizedDescription)
                
                NotificationViewModel.uploadNotification(toUid: self.post.ownerId, type: .comment,post: self.post)
                
            }
            
        }catch{
            print(error.localizedDescription)
        }
        }
      
        
        
      
        
        
    }
    
    private var listener: ListenerRegistration?
    
    func fetchComment() {

        guard let postId = post.id else { return }

        let query = Post_Collection
            .document(postId)
            .collection("post-comments")
            .order(by: "timestamp", descending: true)

        listener = query.addSnapshotListener { snapshot, error in

            guard let snapshot = snapshot else { return }

            for change in snapshot.documentChanges {

                if change.type == .added {
                    if let comment = try? change.document.data(as: Comment.self) {
                        self.comments.insert(comment, at: 0)
                    }
                }
            }
        }
    }
    
}
