//
//  NotificationCellViewModel.swift
//  Insta
//
//  Created by Ayush Singh on 21/02/26.
//
import Foundation
import Combine
import FirebaseFirestore

class NotificationCellViewModel:ObservableObject{
    
    @Published var notification:Notification
    @Published var user:User?
    
    init(notification:Notification){
        self.notification=notification
        self.checkIfIsFollowed()
        Task{
            await self.fetchNotificationPost()
        }
    }
    
    func follow(){
        let uid = notification.uid
        UserService.follow(uid: uid) { error in
            self.notification.isFollowed=true
            NotificationViewModel.uploadNotification(toUid: uid, type: .follow)
        }
    }
    
    func unfollow(){
        let uid = notification.uid
        UserService.unfollow(uid: uid) { error in
            self.notification.isFollowed=false
        }
    }
    
    func checkIfIsFollowed(){
        guard notification.type == .follow else{return}
         let uid = notification.uid
                UserService.checkIfIsFollowed(uid: uid) { result in
                    self.notification.isFollowed = result
                }
    }
    
    func fetchNotificationPost()async{
        guard let postId = notification.postID else{return}
        do{
            let snapshot = try await Post_Collection.document(postId).getDocument()
            self.notification.post = try snapshot.data(as: Post.self)
            
        }catch{
            print(error.localizedDescription)
        }
    }
    
    func fetchUser(){
        let userUid=notification.uid
        Task{
            do{
                let fetchedUser = try await UserService.fetchUser(with: userUid)
                await MainActor.run {
                    self.user=fetchedUser
                }
            }catch{
                print(error.localizedDescription)
            }
        }
    }
    
    
    
}
