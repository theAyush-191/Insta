//
//  FeedCellModel.swift
//  Insta
//
//  Created by Ayush Singh on 16/02/26.
//
import SwiftUI
import Combine
import FirebaseAuth
import FirebaseFirestore

class FeedCellViewModel:ObservableObject{
    
    @Published var post:Post
    @Published var user:User?
    
    init(post: Post) {
        self.post = post
        self.checkIfLiked()
        Task{
            await fetchUser()
        }
    }
    
    var likeString:String{
        var label = post.likes>1 ? "likes" : "like"
        return "\(post.likes) \(label)"
    }
    
    func fetchUser() async{
       let id = post.ownerId
        do{
            let snapshot = try await User_Collection.document(id).getDocument()
            self.user = try snapshot.data(as: User.self)
        }catch{
            print(error.localizedDescription)
        }
    }
    
    func like(){
        guard let uid = Auth.auth().currentUser?.uid else{return}
        guard let postId = post.id else{return}
        
        Post_Collection.document(postId).collection("post_likes").document(uid).setData([:]) { _ in
            User_Collection.document(uid).collection("user_likes").document(postId).setData([:]){ _ in
                Post_Collection.document(postId).updateData(["likes":self.post.likes+1])
                self.post.isLiked=true
                self.post.likes+=1
                NotificationViewModel.uploadNotification(toUid: self.post.ownerId, type: .like, post: self.post)
            }
        }
    }
    
    
    func unlike(){
        guard post.likes > 0 else {return}
        guard let uid = Auth.auth().currentUser?.uid else{return}
        guard let postId = post.id else{return}
        
        Post_Collection.document(postId).collection("post_likes").document(uid).delete() { _ in
            User_Collection.document(uid).collection("user_likes").document(postId).delete(){ _ in
                Post_Collection.document(postId).updateData(["likes":self.post.likes-1])
                self.post.isLiked=false
                self.post.likes-=1
            }
        }
    }
    
    func checkIfLiked(){
        guard let uid = Auth.auth().currentUser?.uid else{return}
        guard let postId = post.id else{return}
        
        User_Collection.document(uid).collection("user_likes").document(postId).getDocument { snapshot, _ in
            guard let didLike=snapshot?.exists else{return}
            self.post.isLiked=didLike
        }
    }
    
}
