//
//  EditProfileSheet.swift
//  Insta
//
//  Created by Ayush Singh on 08/02/26.
//

import SwiftUI
import PhotosUI
import FirebaseAuth
internal import FirebaseFirestoreInternal

struct EditProfileView: View {

    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var viewModel : AuthViewModal
    
    
    @State private var selectedItem: PhotosPickerItem?
    @State private var isSaving = false
    
    @State var tempName:String=""
    @State var tempUsername:String=""
    @State var tempBio:String=""
    @State var tempUrl:String=""
    @State var tempImage:UIImage?=nil

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {

                // Profile Image
                VStack {
                    ZStack{
                        if let tempImage = tempImage{
                            Image(uiImage: tempImage).resizable().scaledToFill()
                        }else{
                            ProfileImageView(size: 90, urlString: tempUrl)
                        }
                    }.frame(width: 90, height: 90)
                        .clipShape(Circle())
                    
                    PhotosPicker(selection: $selectedItem, matching: .images) {
                        Text("Change profile photo")
                            .font(.footnote)
                            .foregroundColor(.blue)
                    }
                }

                // Fields
                VStack(spacing: 16) {

                    TextField("Name", text: $tempName)
                        .textFieldStyle(.roundedBorder)

                    TextField("Username", text: $tempUsername)
                        .autocapitalization(.none)
                        .disableAutocorrection(true)
                        .textFieldStyle(.roundedBorder)

                    TextField("Bio", text: $tempBio, axis: .vertical)
                        .lineLimit(3...5)
                        .textFieldStyle(.roundedBorder)
                }

//                if let errorMessage {
//                    Text(errorMessage)
//                        .font(.footnote)
//                        .foregroundColor(.red)
//                }

                Spacer()
            }
            .padding()
            .navigationTitle("Edit Profile")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {

//                ToolbarItem(placement: .topBarLeading) {
//                    Button("Cancel") {
//                        dismiss()
//                    }
//                }

                ToolbarItem(placement: .topBarTrailing) {
                    Button(isSaving ? "Saving..." : "Save") {
                        saveProfile()
                    }
                    .disabled(isSaving)
                    .fontWeight(.semibold)
                }
            }
            .onChange(of: selectedItem) { _, _ in
                Task{
                    if let data = try await selectedItem?.loadTransferable(type: Data.self){
                        if let image = UIImage(data: data){
                                    tempImage = image
                        }
                    }
                }
            }
            .onAppear{
                if let user = viewModel.currentUser{
                    tempName=user.name
                    tempUsername=user.username
                    tempBio=user.bio
                    tempUrl=user.profileURL
                }
            }
        }
    }

    // MARK: - Helpers

    func loadData(image:UIImage?)async throws{
//        do{
            guard let uid = viewModel.userSession?.uid else{ return }
            if let image = image{
                try await ImageUploader().uploadImage(image: image,uid:uid)
            }
            let data=[
                "name":tempName,
                "username":tempUsername,
                "username_lowercase":tempUsername.trimmingCharacters(in: .whitespacesAndNewlines).lowercased(),
                "bio":tempBio
            ]
        try await User_Collection.document(uid).setData(data,merge: true)
//            }catch{
//                print(error.localizedDescription)
//                }
    }

    func saveProfile() {
        Task{
            do{
            try await loadData(image: tempImage)
                try await viewModel.fetchUser()
            }catch{
                print(error.localizedDescription)
            }
            
        }
        dismiss()
    }
}

//#Preview {
//    EditProfileView()
//}
