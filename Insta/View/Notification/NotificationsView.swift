//
//  NotificationView.swift
//  Insta
//
//  Created by Ayush Singh on 31/01/26.
//

import SwiftUI

struct NotificationsView: View {
    @ObservedObject var viewModel=NotificationViewModel()
    
 
    @State var following: Bool = true
    
    var body: some View {
        ScrollView{
            LazyVStack(spacing:5){
                ForEach(viewModel.notifications){notification in
                    NotificationsCellView(viewModel: NotificationCellViewModel(notification: notification))
                        .padding(.horizontal,10)
//
                }
            }
        }.navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text("Notifications").font(.title).fontWeight(.bold)
            }
        }
    }
}

//#Preview {
//    NotificationsView()
//}
