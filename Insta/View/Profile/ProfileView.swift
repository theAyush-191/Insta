//
//  ProfileView.swift
//  Insta
//
//  Created by Ayush Singh on 31/01/26.
//

import SwiftUI
import Combine

struct ProfileView: View {
//    @Binding var profileType:Bool

    
    @StateObject var profileViewModel:ProfileViewModel
    @StateObject var postViewModel=PostViewModel()
    
    var user:User
    
    init(user:User){
        self.user = user
        
//        self.profileViewModel=ProfileViewModel(user: user)
        
        _profileViewModel=StateObject(wrappedValue: ProfileViewModel(user: user))
    }
    
    
    var body: some View {
        ScrollView{
            VStack(alignment: .leading,spacing: 10){
                ProfileHeaderView(profileViewModel:profileViewModel,postViewModel: postViewModel)
                Divider()
                PostGridView(viewModel: postViewModel)
                
            }.padding(.horizontal,18)
        }.navigationBarTitleDisplayMode(.inline)
                .toolbar {
            // CENTERED TITLE
                    ToolbarItem(placement: .principal) {
                Text(user.username)
                    .font(.title)
                    .fontWeight(.semibold)
            }
            
//            // TRAILING BUTTON (optional)
//            ToolbarItem(placement: .navigationBarTrailing) {
//                Button{
//                    print("sidebar tapped")
//                }
//                label: {
//                    Image(systemName: "line.3.horizontal")
//                        .foregroundColor(.primary)
//                        .imageScale(.large)
//                }
//            }
        }
                .task {
                    await fetchUserPostIfNeeded()
                }
    }
    
    private func fetchUserPostIfNeeded() async{
        guard let uid = user.id else{return}
        if postViewModel.posts.isEmpty{
            await postViewModel.fetchPostsForUser(uid: uid)
        }
    }
    
}



//#Preview {
//    ProfileView(user: )
//}
