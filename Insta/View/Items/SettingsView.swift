//
//  SidebarView.swift
//  Insta
//

import SwiftUI

struct SidebarView: View {
    
    @EnvironmentObject var viewModel: AuthViewModal
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        
        NavigationStack {
            
            VStack(alignment: .leading, spacing: 25) {
                
                // MARK: - User Header
                if let user = viewModel.currentUser {
                    
                    VStack(alignment: .leading, spacing: 12) {
                        
                        AsyncImage(url: URL(string: user.profileURL)) { image in
                            image
                                .resizable()
                                .scaledToFill()
                        } placeholder: {
                            Circle()
                                .fill(Color.gray.opacity(0.3))
                        }
                        .frame(width: 80, height: 80)
                        .clipShape(Circle())
                        
                        Text(user.username)
                            .font(.title2)
                            .bold()
                        
                        Text(user.email ?? "")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                        
//                        // MARK: - Stats
//                        HStack(spacing: 20) {
//                            statView(value: "24", title: "Posts")
//                            statView(value: "120", title: "Followers")
//                            statView(value: "180", title: "Following")
//                        }
                    }
                }
                
                Divider()
                
                // MARK: - Menu Options
                
                VStack(spacing: 20) {
                    NavigationLink{
                        EditProfileView()
                    }
                    label:{
                        SideBarRow(icon: "person", title: "Profile")
                    }
                    
                    SideBarRow(icon: "bookmark", title: "Saved")
                    
//                    SideBarRow(icon: "gearshape", title: "Settings")
                    
                    SideBarRow(icon: "questionmark.circle", title: "Help & Support")
                    
                    SideBarRow(icon: "info.circle", title: "About")
                    
                    SideBarRow(icon: "star", title: "Rate App")
                }
                
                Spacer()
                
                Divider()
                
                // MARK: - Logout
                
                Button {
                    logout()
                } label: {
                    HStack(spacing: 15) {
                        Image(systemName: "arrow.backward.circle")
                        Text("Logout")
                            .bold()
                    }
                    .foregroundColor(.red)
                }
                .padding(.bottom)
            }
            .padding()
            .navigationTitle("Menu")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "xmark")
                    }
                }
            }
        }
    }
    
    // MARK: - Helpers
    
    private func logout() {
        do {
            try viewModel.signout()
        } catch {
            print(error.localizedDescription)
        }
    }
    
    private func statView(value: String, title: String) -> some View {
        VStack {
            Text(value)
                .bold()
            Text(title)
                .font(.caption)
                .foregroundColor(.gray)
        }
    }
}

struct SideBarRow: View {
    
    let icon: String
    let title: String
    
    var body: some View {
        HStack(spacing: 15) {
            Image(systemName: icon)
            Text(title)
            Spacer()
        }
        .foregroundColor(.primary)
    }
}
