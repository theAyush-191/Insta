//
//  Comment.swift
//  Insta
//
//  Created by Ayush Singh on 19/02/26.
//
import SwiftUI
import FirebaseFirestore

struct Comment:Identifiable,Codable{
    @DocumentID var id : String?
    var username:String
    var profileURL:String
    var uid:String
    var postOwnerUid:String
    var commentText:String
    var timestamp:Timestamp
}
