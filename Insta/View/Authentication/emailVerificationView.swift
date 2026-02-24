//
//  emailVerificationView.swift
//  Insta
//
//  Created by Ayush Singh on 07/02/26.
//

import SwiftUI
import FirebaseAuth

struct emailVerificationView: View {
    
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var viewModal: AuthViewModal
    
//    @State var verified : Bool = false
    
    var body: some View {
        VStack(spacing: 16) {
            
            Spacer().frame(height: 20)
            
            // Title
            Text("Check your email")
                .font(.title3)
                .fontWeight(.semibold)
            
            // Description
            Text("We sent a verification link to your email. Open it to finish setting up your account.")
                .font(.footnote)
                .foregroundColor(.gray)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 12)
            
            Spacer().frame(height: 10)
            
            // Primary CTA
            Button {
                Task {
                    
                    let result = await viewModal.checkVerification()
                    if result{
                        dismiss()
                    }
                }
            } label: {
                capsuleStyleText(text: "I've verified my email", backColor: .blue)
            }
            
            // Secondary action
            Button {
                
                    viewModal.resendEmail()
               
            } label: {
                Text("Resend email")
                    .font(.footnote)
                    .foregroundColor(.gray)
            }
            .padding(.top, 4)
            
            Button {
                            try? viewModal.signout()
                            dismiss()
                        } label: {
                            Text("Cancel and Sign Out")
                                .font(.footnote)
                                .foregroundColor(.red)
                        }
                        .padding(.top, 8)
            
            Spacer()
        }
        .padding()
        .interactiveDismissDisabled(true)
       .onChange(of: viewModal.isVerified) { oldValue, newValue in
        if newValue {
            dismiss()
        }
    }
    }
    
    
}

#Preview {
    emailVerificationView().environmentObject(AuthViewModal())
}
