//
//  ForgotPasswordView.swift
//  Insta
//
//  Created by Ayush Singh on 04/02/26.
//

import SwiftUI

struct ForgotPasswordView: View {

    @Environment(\.dismiss) var dismiss
    @State private var email = ""

    var isValidEmail: Bool {
        email.contains("@") && email.contains(".")
    }

    var body: some View {
        VStack {

            Spacer()

            // 🔹 Header
            VStack(spacing: 10) {
                Image(systemName: "lock.circle")
                    .font(.system(size: 60))
                    .foregroundStyle(.blue)

                Text("Trouble logging in?")
                    .font(.system(size: 26, weight: .bold))

                Text("Enter your email and we’ll send you a link to reset your password.")
                    .font(.system(size: 15))
                    .foregroundStyle(.gray)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 32)
            }
            .padding(.bottom, 32)

            // 🔹 Email Field
            CustomTextFields(
                label: "Email",
                text: $email,
                iconName: "envelope"
            )
            .padding(.horizontal)

            // 🔹 Reset Button
            Button {
                print("Send reset link")
            } label: {
                Text("Send Login Link")
                    .font(.system(size: 16, weight: .semibold))
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(isValidEmail ? Color.blue : Color.blue.opacity(0.4))
                    .foregroundStyle(.white)
                    .clipShape(.capsule)
            }
            .disabled(!isValidEmail)
            .padding(.horizontal)
            .padding(.top, 24)

            Spacer()

//            // 🔹 Back to Login
//            Button {
//                dismiss()
//            } label: {
//                Text("Back to Login")
//                    .font(.system(size: 14, weight: .semibold))
//                    .foregroundStyle(.blue)
//            }
//            .padding(.bottom, 20)
        }
        .background(Color.white)
        .ignoresSafeArea(.keyboard)
    }
}

#Preview {
    ForgotPasswordView()
}
