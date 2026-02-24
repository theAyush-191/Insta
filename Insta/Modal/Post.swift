//
//  profile.swift
//  Insta
//
//  Created by Ayush Singh on 15/02/26.
//

import Foundation
import FirebaseFirestore

struct Post:Codable,Identifiable{
    
    @DocumentID var id : String?
    
    var ownerId:String
    var ownerName:String
    var ownerProfileURL:String
    var caption:String
    var imageUrls:[String]
    var timestamp:Timestamp
    var likes:Int

    var isLiked:Bool? = false
}
