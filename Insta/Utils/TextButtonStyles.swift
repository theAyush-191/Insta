//
//  TextButtonStyles.swift
//  Insta
//
//  Created by Ayush Singh on 04/02/26.
//

import SwiftUI

struct capsuleStyleText: View {
    var text:String = ""
    var foreColor: Color = .white
    var backColor: Color = .black
    var body: some View {
        Text(text).font(.system(size: 20,weight: .semibold)).foregroundStyle(foreColor).padding(.horizontal,10).padding(.vertical,15).frame(maxWidth: .infinity).background(Color(backColor)).clipShape(.capsule).padding(.horizontal,25)
    }
}

struct capsuleBorderStyleText: View {
    var text:String = ""
    var foreColor: Color = .blue
    var cornerRadius:CGFloat = 30
    var body: some View {
        Text(text).font(.system(size: 20,weight: .semibold)).foregroundStyle(foreColor).padding(.horizontal,10).padding(.vertical,15).frame(maxWidth: .infinity).background(RoundedRectangle(cornerRadius: cornerRadius).stroke(lineWidth: 1))
            .padding(.horizontal,25)

    }
}

//#Preview {
//    TextButtonStyles()
//}
