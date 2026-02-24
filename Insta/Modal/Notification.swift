//
//  Notifications.swift
//  Insta
//
//  Created by Ayush Singh on 19/02/26.
//
import Foundation
import FirebaseFirestore

struct Notification:Identifiable,Decodable{
    @DocumentID var id:String?
    var uid:String
    var profileURL:String
    var username:String
    var name:String
    var postID:String?
    var type : NotificationType
    var timestamp:Timestamp
    
    var isFollowed:Bool? = false
    
    var post:Post?
    
}

enum NotificationType:Int, Decodable{
    case like
    case comment
    case follow
    
    var notificationMessage:String{
        switch self {
        case .like:
            return "like one of your post."
        case .comment:
            return "commented on your post"
        case .follow:
            return "started following you"
        }
    }
}
