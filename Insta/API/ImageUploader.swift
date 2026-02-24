//
//  ImageUploader.swift
//  Insta
//
//  Created by Ayush Singh on 07/02/26.
//

import SwiftUI
import Firebase
import FirebaseAuth
import FirebaseStorage
import FirebaseFirestore

struct ImageUploader{
    
    func uploadImage(image:UIImage,uid:String) async throws{
        guard let imageData = image.jpegData(compressionQuality: 0.8) else{return}
       
        let fileName = uid
        
        let ref = Storage.storage().reference().child("profile_Images").child("\(fileName).jpg")
       
        _ = try await ref.putDataAsync(imageData)
        
        let downloadURL = try await ref.downloadURL()
        
        try await Firestore.firestore().collection("users").document(fileName).setData(["profileURL":downloadURL.absoluteString],merge: true)
        
    }
    
    func uploadPost(images:[UIImage],caption:String,name:String,profileUrl:String) async throws{
        
        guard let uid = Auth.auth().currentUser?.uid else{return}
        
        let postId=UUID().uuidString
        
        var imageUrls:[String]=[]
        
        for image in images{
            guard let imageData = image.jpegData(compressionQuality: 0.8) else{return}
            
            
            let ref = Storage.storage().reference().child("post_Images").child(uid).child("\(postId)_\(UUID().uuidString).jpg")
            
            _ = try await ref.putDataAsync(imageData)
            
            let downloadURL = try await ref.downloadURL()
            imageUrls.append(downloadURL.absoluteString)
        }
        
        let postData:[String:Any] = [
            "ownerId":uid,
            "imageUrls":imageUrls,
            "caption":caption,
            "timestamp":Timestamp(),
            "likes":0,
            "ownerName": name,
              "ownerProfileURL": profileUrl
        ]
        
        try await Firestore.firestore()
            .collection("posts")
            .document(postId)
            .setData(postData)
        
    }
}

