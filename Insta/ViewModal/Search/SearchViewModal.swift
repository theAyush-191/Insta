//
//  SearchViewModal.swift
//  Insta
//
//  Created by Ayush Singh on 09/02/26.
//
import Foundation
import FirebaseFirestore
import Combine
import SwiftUI

class SearchViewModal: ObservableObject {
    @Published var users:[User]=[]
    
    func fetchUsersWithUsername(_ username:String) async {
        
        let text = username
            .trimmingCharacters(in: .whitespacesAndNewlines)
            .lowercased()
        
        guard !text.isEmpty else {
                    users = []
            print("isEmpty")
                    return
                }
        do{
            let snapshot = try await User_Collection.order(by: "username_lowercase").start(at: [text]).end(at: [text+"\u{f8ff}"]).limit(to: 20).getDocuments()
            
            let fetchedUsers = snapshot.documents.compactMap({try? $0.data(as:User.self)})
//            for doc in snapshot.documents {
//                print(doc.data())
//            }
            
            await MainActor.run {
                        self.users = fetchedUsers
                    }
            
            print("NotEmpty")
            print(users)
        }catch{
            print(error.localizedDescription)
        }
    }
    
}
