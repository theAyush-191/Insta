//
//  ImageFetcher.swift
//  Insta
//
//  Created by Ayush Singh on 12/02/26.
//

import SwiftUI
import Kingfisher
struct ProfileImageView:View{
    var size:CGFloat
    var urlString:String
    
    var body : some View {
        if let url = URL(string: urlString), !urlString.isEmpty{
            KFImage(url).resizable().scaledToFill()
                .frame(width: size, height: size)
                .clipShape(Circle())
        }
        else{
            Image(systemName: "person.circle.fill")
                .resizable()
                .frame(width: size, height: size)
                .foregroundStyle(.gray)
            
        }
    }
}




