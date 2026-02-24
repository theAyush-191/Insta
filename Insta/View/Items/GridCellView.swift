//
//  GridCellView.swift
//  Insta
//
//  Created by Ayush Singh on 15/02/26.
//
import SwiftUI
import Kingfisher

struct GridCell: View {
    
    let post: Post
    
    var body: some View {
        
        GeometryReader { geo in
            
            let size = geo.size.width
            
            ZStack(alignment: .topTrailing) {
                
                if let firstImage = post.imageUrls.first {
                    
                    KFImage(URL(string: firstImage))
                        .resizable()
                        .scaledToFill()
                        .frame(width: size, height: size)
                        .clipped()
                }
                
//                if post.imageUrls.count > 1 {
//                    Image(systemName: "square.fill.on.square.fill")
//                        .foregroundColor(.white)
//                        .padding(6)
//                }
            }
        }
        .aspectRatio(1, contentMode: .fit)
    }
}
