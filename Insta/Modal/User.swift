//
//  Untitled.swift
//  Insta
//
//  Created by Ayush Singh on 08/02/26.
//

import Foundation
import FirebaseFirestore

struct User:Codable,Identifiable{
    var bio:String
    var createdAt:Timestamp
    var email:String
    var name:String
    var username:String
    var username_lowercase:String
    var profileURL:String
    //var profileUrl:String
    
    var isFollowed:Bool?=false
    @DocumentID var id:String?
    
    
    
}

