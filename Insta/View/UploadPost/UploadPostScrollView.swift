//
//  UploadPostScrollView.swift
//  Insta
//
//  Created by Ayush Singh on 03/02/26.
//

import SwiftUI

struct UploadPostScrollView: View {
    let images : [UIImage]
    let selectedImages:UIImage?
    
    let onTapImage:(UIImage)->Void
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
        HStack(spacing: 2) {
            ForEach(Array(images.enumerated()),id: \.offset) { index, image in
                Image(uiImage: image).resizable().scaledToFill()
                    .frame(width: 100, height: 100).clipShape(.rect).onTapGesture {
                        withAnimation(.easeInOut) {
                            onTapImage(image)
                        }
                        
                    }
            }
        }
        .padding(.horizontal)
    }
        .padding(.top, 8)

    }
}

//#Preview {
//    let image : [UIImage] = []
//    UploadPostScrollView(scrollImage: .constant(image), onTapImage: (UIImage) -> Void)
//}
