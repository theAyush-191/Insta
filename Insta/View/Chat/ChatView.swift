//
//  ChatView.swift
//  Insta
//
//  Created by Ayush Singh on 16/02/26.
//

import SwiftUI

struct ChatView: View {
    
    var body: some View {
        VStack(spacing: 20) {
            
            Spacer()
            
            // 🔹 Icon
            Image(systemName: "message.fill")
                .resizable()
                .scaledToFit()
                .frame(width: 80, height: 80)
                .foregroundStyle(.gray.opacity(0.6))
            
            // 🔹 Title
            Text("Chat Feature")
                .font(.system(size: 22, weight: .semibold))
            
            // 🔹 Subtitle
            Text("This feature is coming soon.\nStay tuned for updates!")
                .font(.system(size: 16))
                .foregroundStyle(.gray)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 30)
            
            Spacer()
        }
        .navigationTitle("Messages")
        .navigationBarTitleDisplayMode(.inline)
        .background(Color(.systemBackground))
    }
}

#Preview {
    NavigationStack {
        ChatView()
    }
}
