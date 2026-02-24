//
//  FeedCellView.swift
//  Insta
//
//  Created by Ayush Singh on 31/01/26.
//

import SwiftUI
internal import FirebaseCore
import Kingfisher
import Combine


struct FeedCellView: View {
//    @State var isLiked : Bool = false
    @State var likeCount : Int = 1
    @State private var selectedIndex = 0

    @ObservedObject var viewModel:FeedCellViewModel
//    @ObservedObject var feedViewModel:FeedViewModel
    
    var isLiked:Bool{
        return viewModel.post.isLiked ?? false
    }
    
    init(viewModel:FeedCellViewModel){
        self.viewModel=viewModel
    }
    
    var body: some View {
        VStack(alignment:.leading,spacing:5){
            NavigationLink {
                if let user=viewModel.user{
                    ProfileView(user:user)
                }
            } label: {
                HStack(spacing:10){
                    KFImage(URL(string:viewModel.post.ownerProfileURL)).resizable().scaledToFill().frame(width: 36,height: 36).clipped().cornerRadius(18)
                    Text(viewModel.post.ownerName).font(.system(size:20)).bold()
                }
                .padding(15)
            }.tint(.black)

            
            
            TabView(selection: $selectedIndex) {
                          
                          ForEach(viewModel.post.imageUrls.indices, id: \.self) { index in
                              
                              KFImage(URL(string: viewModel.post.imageUrls[index]))
                                  .resizable()
                                  .scaledToFill()
                                  .frame(maxWidth: .infinity, maxHeight: 420)
                                  .clipped()
                                  .tag(index)
                          }
                      }
            .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
                      .frame(height: 420)
                      
                      // MARK: - Dots Indicator (Only if multiple)
                      
                      if viewModel.post.imageUrls.count > 1 {
                          HStack(spacing: 6) {
                              ForEach(0..<viewModel.post.imageUrls.count, id: \.self) { index in
                                  Circle()
                                      .fill(index == selectedIndex ? Color.blue : Color.gray.opacity(0.4))
                                      .frame(width: 6, height: 6)
                              }
                          }
                          .frame(maxWidth: .infinity)
                      }
            
            HStack(spacing:10){
                Button(action: {
                    isLiked ? viewModel.unlike():viewModel.like()
                }){
                    Image(systemName: isLiked ? "heart.fill" : "heart").resizable().frame(width: 25,height: 25)
                }.foregroundStyle(Color(isLiked ? .red : .black ))
                
                NavigationLink{
                    CommentView(post: viewModel.post)
                }
                label: {
                    Image(systemName: "message").resizable().frame(width: 25,height: 25)
                }.foregroundStyle(Color(.black))
                
                Button(action: {
//                    isLiked.toggle()
                }){
                    Image(systemName: "paperplane").resizable().frame(width: 25,height: 25)
                }.foregroundStyle(Color(.black))
                
            }.padding(.vertical,5).padding(.horizontal,10)
            
            Text(viewModel.likeString).bold().padding(.horizontal,10)
    
            (Text(viewModel.post.ownerName).bold() +
                Text(" ") +
             Text(viewModel.post.caption))
            .padding(.horizontal,10)
            
            Text(viewModel.post.timestamp.dateValue(),style: .relative).foregroundStyle(Color(.gray)).padding(.horizontal,10)
        }.padding(.vertical,10)
        
      
    }
}

//#Preview {
//    FeedCellView()
//}
