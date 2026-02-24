//
//  ProfileActionButton.swift
//  Insta
//
//  Created by Ayush Singh on 02/02/26.
//

import SwiftUI
import PhotosUI
import FirebaseAuth

struct ProfileActionButton: View {
    @Binding var isYourProfile:Bool
    
//    var isFollowed : Bool = false
//    @EnvironmentObject var viewModal:AuthViewModal
    
    @ObservedObject var viewModel:ProfileViewModel
    var isFollowed : Bool{
        return viewModel.user.isFollowed ?? false
    }
    var body: some View {
        Group{
        if isYourProfile{

            NavigationLink(destination: EditProfileView())
            {
                Text("Edit profile").font(.system(size: 18,weight: .semibold)).padding(.horizontal,20).padding(.vertical,10).foregroundStyle(Color(.black)).frame(maxWidth: .infinity).background(Color(.gray).opacity(0.3)).clipShape(.capsule)
            }
            
        }
        else{
            HStack{
                Button(action:{
//                    isFollowed.toggle()
                    isFollowed ? viewModel.unfollow() : viewModel.follow()
                    
                }){
                    Text(isFollowed ? "Following" : "Follow").font(.system(size: 18,weight: .semibold)).padding(.horizontal,20).padding(.vertical,10).foregroundStyle(Color(isFollowed ? .black : .white)).frame(maxWidth: .infinity).background(Color(isFollowed ? .gray : .systemBlue).opacity(isFollowed ? 0.4 : 1)).cornerRadius(8)
                }
                
                NavigationLink{
                    ChatView()
                }
                label:{
                    Text("Message").font(.system(size: 18,weight: .semibold)).padding(.horizontal,20).padding(.vertical,10).foregroundStyle(Color(.black)).frame(maxWidth: .infinity).background(Color(.gray).opacity(0.4)).cornerRadius(10)
                }
            }
        }
        }
    }
}

//#Preview {
//    ProfileActionButton(isYourProfile: .constant(true),profileImage: nil)
//}
