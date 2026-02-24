//
//  UserService.swift
//  Insta
//
//  Created by Ayush Singh on 13/02/26.
//

import Foundation
import Firebase
import FirebaseAuth
import FirebaseFirestore

struct UserService{

    
    static func follow(uid:String,completion:((Error?)->Void)?){
        guard let currentUser = Auth.auth().currentUser?.uid else{ return }
        
        Following_Collection.document(currentUser).collection("user-following").document(uid).setData([:]){_ in
            Followers_Collection.document(uid).collection("user-followers").document(currentUser).setData([:],completion:completion)
        }
        
    }
    
    
    static func unfollow(uid:String,completion:((Error?)->Void)?){
        guard let currentUser=Auth.auth().currentUser?.uid else{return}
        
        Following_Collection.document(currentUser).collection("user-following").document(uid).delete { _ in
            Followers_Collection.document(uid).collection("user-followers").document(currentUser).delete(completion: completion)
        }
    }
    
    static func checkIfIsFollowed(uid:String,completion:@escaping(Bool)->Void){
        guard let currentUser=Auth.auth().currentUser?.uid else{return}
        guard currentUser != uid else{ return }
        
        Following_Collection.document(currentUser).collection("user-following").document(uid).getDocument { snapshot, _ in
            guard let isFollowed = snapshot?.exists else{return}
                completion(isFollowed)
        }
    }
    
    static func fetchUser(with uid:String)async throws ->User?{
        let snapshot = try await User_Collection.document(uid).getDocument()
        return try snapshot.data(as: User.self)
    }

    
}
