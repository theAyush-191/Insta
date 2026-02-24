//
//  UploadPostView.swift
//  Insta
//
//  Created by Ayush Singh on 31/01/26.
//

import SwiftUI
import PhotosUI
import Kingfisher

struct UploadPostView: View {
    @Environment(\.dismiss) var dismiss
    
    @EnvironmentObject var userSession:AuthViewModal
    
    @State private var caption: String = ""

    
    @State var photoPickerItems: [PhotosPickerItem]=[]
    @State var selectedImages:[UIImage]=[]
    @State var mainImage:UIImage?
    var body: some View {
        
        VStack(spacing: 0) {

//            // 🔹 Top Bar
//            HStack {
//                
//                NavigationLink(destination: FeedView()) {
//                    Text("")
//                }
//                Button("Cancel") {
//                    selectedImages = []
//                    caption = ""
//                    dismiss()
//                }
//                .padding(.horizontal, 24)
//                .padding(.vertical, 10)
//                .background(.ultraThinMaterial) // ✅ Frosted glass
//                .clipShape(Capsule())
//                .overlay(
//                    Capsule().stroke(Color.white.opacity(0.25), lineWidth: 1)
//                )
//
//                Spacer()
//
//                Text("New Post")
//                    .font(.system(size: 16, weight: .semibold))
//
//                Spacer()
//                Spacer()
//            }
//            .padding()
//            .background(Color.white)
//
//            Divider()

            ScrollView {
                
                // 🔹 Selected Image Preview
                PhotosPicker(selection: $photoPickerItems, maxSelectionCount: 10,selectionBehavior: .ordered){
                    if let mainImage{
                        Image(uiImage: mainImage).resizable().scaledToFill().frame(width: 350,height: 350)
                    }else{
                        Rectangle()
                            .fill(Color.gray.opacity(0.2))
                            .frame(height: 350)
                            .overlay(
                                Image(systemName: "photo")
                                    .font(.system(size: 40))
                                    .foregroundStyle(.gray)
                            )
                    }
                }
                // 🔹 Gallery Section
                if !selectedImages.isEmpty{
                    UploadPostScrollView(images: selectedImages, selectedImages: mainImage) { image in
                        mainImage = image
                    }
                    
            }
                Divider()
                    .padding(.vertical)

                // 🔹 Caption Section
                HStack(alignment: .top, spacing: 12) {
                    if let url = userSession.currentUser?.profileURL{
                        KFImage(URL(string: url)).resizable().scaledToFill().frame(width: 80,height: 80).clipShape(.circle)
                    }
                    TextField("Write a caption...", text: $caption, axis: .vertical)
                        .font(.system(size: 15))
                }
                .padding()
                
//                Divider()
//                    .padding(.vertical)
                
                            }
            
            Button(action:{
                Task{
                    do{
                        if let url=userSession.currentUser?.profileURL,
                           let name=userSession.currentUser?.name{
                            try await ImageUploader().uploadPost(images: selectedImages, caption: caption,name:name,profileUrl:url)
                        }
                        
                        dismiss()
                    }catch{
                        print(error.localizedDescription)
                    }
                }
            }){
                Text("Share").font(.system(size: 18,weight: .semibold)).padding(.horizontal,20).padding(.vertical,10).foregroundStyle(Color(.white)).frame(maxWidth: .infinity).background(Color(.systemBlue)).clipShape(.capsule).padding(.horizontal,18)
            }

        }
        .background(Color.white)
        .onChange(of: photoPickerItems) { _, _ in
            for items in photoPickerItems{
                Task{
                    if let data = try? await items.loadTransferable(type: Data.self){
                        if let image = UIImage(data:data){
                            await MainActor.run{
                                selectedImages.append(image)
                                
                                if mainImage == nil{
                                    mainImage = image
                                }
                                
                            }
                        }
                    }
                }
            }
        }.navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text("Post").font(.title)
            }
        }
    }
}

#Preview {
    UploadPostView()
}
