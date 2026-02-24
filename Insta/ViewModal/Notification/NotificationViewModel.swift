//
//  NotificationViewModel.swift
//  Insta
//
//  Created by Ayush Singh on 20/02/26.
//
import Foundation
import Combine
import FirebaseAuth
import FirebaseFirestore

@MainActor
class NotificationViewModel: ObservableObject {
    @Published var notifications=[Notification]()

    
    init(){
        Task{
            try await fetchNotification()
        }
        
    }
    
    static func uploadNotification(toUid uid:String,type:NotificationType,post:Post?=nil) {
        guard let currentUser=Auth.auth().currentUser else{return}
        Task{
            do{
            guard let user = try await UserService.fetchUser(with: currentUser.uid) else {return}
            var data:[String:Any]=[
                "timestamp":Timestamp(date: Date()),
                "username":user.username,
                "name":user.name,
                "profileURL":user.profileURL,
                "uid":user.id,
                "type":type.rawValue
                ]
            if let post=post?.id{
                data["postID"]=post
            }
            
                try await Notification_Collection.document(uid).collection("user-notifications").addDocument(data: data)
        }catch{
            print(error.localizedDescription)
        }
        }
        
        
    }
    
    func fetchNotification() async throws {
        guard let userID = Auth.auth().currentUser?.uid else { return }
        
        let query = Notification_Collection.document(userID).collection("user-notifications").order(by: "timestamp", descending: true)
        
        let snapshot = try await query.getDocuments()
        self.notifications = snapshot.documents.compactMap{try? $0.data(as: Notification.self)}
        
    }
    
    
}
