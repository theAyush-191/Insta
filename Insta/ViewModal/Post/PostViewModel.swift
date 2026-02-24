//
//  postImageFetch.swift
//  Insta
//
//  Created by Ayush Singh on 15/02/26.
//
import Foundation
import FirebaseFirestore
import Combine

class PostViewModel:ObservableObject{
    @Published var posts : [Post]=[]
    
    func fetchPosts() async {
        do{
            let snapshot = try await Post_Collection.order(by: "timestamp", descending: true).getDocuments()
            
            self.posts = snapshot.documents.compactMap{try? $0.data(as:Post.self)}
            
            print("Fetched posts:\(posts.count)")
            
        }catch{
            print(error.localizedDescription)
        }
    }
    
    func fetchPostsForUser(uid: String) async {
        do {
            let snapshot = try await Post_Collection
                .whereField("ownerId", isEqualTo: uid)
                .order(by: "timestamp", descending: true)
                .getDocuments()
            
            self.posts = snapshot.documents.compactMap {
                try? $0.data(as: Post.self)
            }
            
        } catch {
            print(error.localizedDescription)
        }
    }
}
