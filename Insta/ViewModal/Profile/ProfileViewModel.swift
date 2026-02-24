//
//  ProfileViewModel.swift
//  Insta
//
//  Created by Ayush Singh on 13/02/26.
//

import Foundation
import Firebase
import FirebaseFirestore
import Combine

class ProfileViewModel:ObservableObject{
    
    @Published var user : User
    @Published var userFollowers:[User]=[]
    @Published var userFollowing:[User]=[]
    
    init(user:User){
        self.user=user
        self.checkIfUserIsFollowed()
        self.checkFollowers()
        self.checkFollowing()
    }
    
    func follow(){

        guard let id = user.id else{return}
        
        UserService.follow(uid: id){ _ in
            self.user.isFollowed = true
            print("Follow")
            NotificationViewModel.uploadNotification(toUid:id, type: .follow)
            print("started following:\(self.user.username)")
        }
    }
    
    func unfollow(){
        guard let id = user.id else{return}
        UserService.unfollow(uid: id){ _ in
            self.user.isFollowed = false
            print("Unfollow")
        }
        
    }
    
    func checkIfUserIsFollowed(){
        guard let id = user.id else{return}
        UserService.checkIfIsFollowed(uid: id){ isFollowed in
            self.user.isFollowed = isFollowed
        }
    }
    
    func checkFollowers(){
        guard let uid=user.id else{return}
                 
                Followers_Collection.document(uid).collection("user-followers").addSnapshotListener{ snapshot, error in
                    guard let document = snapshot?.documents else{return}
                    
                    let followerIds=document.map{$0.documentID}
                    Task{
                        var fetchedFollowers:[User]=[]
                        
                        for id in followerIds{
                            
                            if let follower = try? await UserService.fetchUser(with: id){
                                fetchedFollowers.append(follower)
                            }
                        }
                        
                        await MainActor.run{
                            self.userFollowers=fetchedFollowers
                        }
                    }
        }
    }
    
    func checkFollowing(){
        guard let uid=user.id else{return}
        
        Following_Collection.document(uid).collection("user-following").addSnapshotListener { snapshot, error in
            
            guard let document = snapshot?.documents else{return}
            
            let followingIds=document.map{$0.documentID}
            
            Task{
                
                var fetchedFollowing:[User]=[]
                
                for id in followingIds{
                    
                    if let following = try? await UserService.fetchUser(with: id){
                        fetchedFollowing.append(following)
                    }
                }
                await MainActor.run{
                    self.userFollowing=fetchedFollowing
                }
            }
        }
    }
    
}
