//
//  MainTabsView.swift
//  Insta
//
//  Created by Ayush Singh on 31/01/26.
//

import SwiftUI

struct MainTabsView: View {
    @State var personalAccount : Bool = true
    @EnvironmentObject var viewModal:AuthViewModal
    @State var showSettings:Bool=false
    @State var selectedTab = 0

    var body: some View{

        NavigationStack{
            TabView(selection: $selectedTab){
                FeedView().tabItem {
                    Image(systemName: "house")
                }.tag(1)
                SearchView().tabItem {
                    Image(systemName: "magnifyingglass")
                }.tag(2)
                ChatView().tabItem {
                    Image(systemName: "bubble")
                }.tag(3)
                NotificationsView().tabItem {
                    Image(systemName: "heart")
                }.tag(4)
                
                if let user = viewModal.currentUser{
                    ProfileView(user:user).tabItem {
                        Image(systemName: "person")
                    }.tag(5)
                }
               
                
            }.navigationBarTitleDisplayMode(.inline)
            .toolbar {
                // Dynamic toolbar
                ToolbarItem(placement: .principal) {
                    if selectedTab == 2 {
                        Text("Search")
                            .font(.title)
                            .fontWeight(.semibold)
                    }
                    else if selectedTab == 4 {
                       Text("Notifications")
                        .font(.title)
                        .fontWeight(.semibold)
                    }else if selectedTab == 5, let user = viewModal.currentUser {
                        Text(user.username)
                            .font(.title)
                            .fontWeight(.semibold)
                    }
                }
                
                // Optional settings button only on Profile tab
                if selectedTab == 5 {
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button {
                            showSettings.toggle()
                            print("Settings tapped")
                        } label: {
                            Image(systemName: "line.3.horizontal")
                                .foregroundColor(.primary)
                                .imageScale(.large)
                        }
                    }
                }
            }
            .sheet(isPresented: $showSettings) {
                SidebarView()
            }
        }
    }
}

//#Preview {
//    MainTabsView().environmentObject(AuthViewModal)
//}
