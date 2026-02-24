//
//  CustomTextFields.swift
//  Insta
//
//  Created by Ayush Singh on 04/02/26.
//

import SwiftUI

struct CustomTextFields: View {
    var label:String="Password"
    @Binding var text : String
    var iconName:String="lock"
    var isSecure:Bool=false
    
    
    var body: some View {
        if !isSecure{
            HStack{
                Image(systemName: iconName).resizable().aspectRatio(contentMode: .fit).frame(width:20,height: 20).padding(.leading,10)
                TextField(label, text:$text).font(.system(size: 20,weight: .semibold)).padding(.trailing,10).padding(.vertical,20)
            }.frame(maxWidth: .infinity).background(RoundedRectangle(cornerRadius: 18).stroke(lineWidth: 1)).padding(.horizontal,25)
            
        }else{
            HStack{
                Image(systemName: iconName).resizable().aspectRatio(contentMode: .fit).frame(width:20,height: 20).padding(.leading,10)
                SecureField(label, text:$text).font(.system(size: 20,weight: .semibold)).padding(.trailing,10).padding(.vertical,20)
            }.frame(maxWidth: .infinity).background(RoundedRectangle(cornerRadius: 18).stroke(lineWidth: 1)).padding(.horizontal,25)
            
        }
        
    }
}

#Preview {
    CustomTextFields(text: .constant(""))
}
