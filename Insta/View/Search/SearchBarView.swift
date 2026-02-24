//
//  SearchBarView.swift
//  Insta
//
//  Created by Ayush Singh on 02/02/26.
//

import SwiftUI

struct SearchBarView: View {
    @Binding var text:String
    @Binding var isEditing:Bool
    @FocusState var isFocused : Bool
    var body: some View {
        HStack(spacing: 10){
            if (isEditing==true){
                Button(action:{
                    isEditing = false
                    isFocused = false
                    UIApplication.shared.endEditing()
                }){
                    Image(systemName: "arrow.left").font(.system(size: 20, weight: .medium))
                        .foregroundStyle(.black)
                }
            }
            
            TextField("Search", text: $text).padding(.horizontal,38).padding(.vertical,12).background(Color(.systemGray5)).cornerRadius(8).overlay(
                HStack{
                    Image(systemName: "magnifyingglass").padding(12).frame(maxWidth:.infinity,alignment: .leading).foregroundStyle(.gray)
                }
            ).focused($isFocused)
                .onTapGesture {
                    isEditing = true
                }
            
            if (text != ""){
                Button(action:{
                    withAnimation(.easeInOut) {
                        text = ""
                    }
                   
                }){
                    Image(systemName:"multiply.circle").font(.system(size: 20, weight: .medium))
                        .foregroundStyle(.black).transition(.move(edge: .trailing))
                }
            }
            
            
        }
    }
}

#Preview {
    SearchBarView(text: .constant(""),isEditing: .constant(false))
}
