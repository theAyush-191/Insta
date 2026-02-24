//
//  SearchView.swift
//  Insta
//
//  Created by Ayush Singh on 31/01/26.
//

import SwiftUI

struct SearchView: View {
    @State var searchText = ""
    @State var inSearchMode = false
    
    @StateObject var viewModal = SearchViewModal()
    @StateObject var postViewModel=PostViewModel()
    var body: some View {
       ScrollView{
           HStack{
               SearchBarView(text: $searchText,isEditing: $inSearchMode).padding()
           }
           ZStack{
               if inSearchMode{
                   UserListView(users:viewModal.users,title:"")
               }else{
                   PostGridView(viewModel:postViewModel)
               }
           }
       }
       .onChange(of: searchText) { newValue in
                   inSearchMode = !newValue.isEmpty
               }
       .task(id: searchText){
               try? await Task.sleep(nanoseconds: 300_000_000)
           await viewModal.fetchUsersWithUsername(searchText)
           print(viewModal.users)
       }.task{
           guard postViewModel.posts.isEmpty else { return }
           await postViewModel.fetchPosts()
       }
    }
}

//#Preview {
//    SearchView()
//}
