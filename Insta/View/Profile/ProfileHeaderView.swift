//
//  ProfileHeaderView.swift
//  Insta
//
//  Created by Ayush Singh on 02/02/26.
//

import SwiftUI
import FirebaseAuth

struct ProfileHeaderView: View {
    @State var isYourProfile: Bool = false
//    @Binding var editProfile: Bool
    @StateObject var profileViewModel:ProfileViewModel
    @ObservedObject var postViewModel:PostViewModel
    @State var name : String = ""
    @State var username : String = ""
    @State var bio : String = ""

//    @State var profileImage : UIImage?
    
    @EnvironmentObject var viewModel:AuthViewModal
    
//    var user:User
    
    var body: some View {
        VStack{
            HStack(spacing: 20){
//                if let user=viewModel.currentUser{
                ProfileImageView(size: 90, urlString:profileViewModel.user.profileURL )
                    
//                }
                Spacer()
                VStack(alignment: .leading,spacing: 10){
                    
                    Text(profileViewModel.user.name).font(.system(size: 18,weight: .semibold))
                    HStack{
                        ProfileStatsView(value: postViewModel.posts.count, category: "Posts")
                        NavigationLink{
                            UserListView(users:profileViewModel.userFollowers,title:"Followers")
                        }
                        label:{
                            ProfileStatsView(value: profileViewModel.userFollowers.count, category: "Followers")
                        }.tint(.black)
                        
                        NavigationLink{
                            UserListView(users:profileViewModel.userFollowing,title:"Following")
                        }
                        label:{
                            ProfileStatsView(value: profileViewModel.userFollowing.count, category: "Following")
                        }.tint(.black)
                    }
                }
                Spacer()
            }
            
            Text(profileViewModel.user.bio).font(.system(size: 16))
            
            ProfileActionButton(isYourProfile: $isYourProfile,viewModel: profileViewModel)
        }.onAppear(){
            if profileViewModel.user.id == viewModel.userSession?.uid{
                isYourProfile=true
            }else{
                isYourProfile=false
                }
        }
        
    }
}

struct ProfileStatsView:View {
    var value : Int
    var category : String
    
    var body: some View {
        VStack{
            Text("\(value)").font(.system(size: 16,weight: .bold))
            Text(category).font(.system(size: 16))
        }
    }
}

//#Preview {
//    ProfileHeaderView(editProfile:.constant(false))
//}
