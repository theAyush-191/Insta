//
//  CreateAccountView.swift
//  Insta
//
//  Created by Ayush Singh on 04/02/26.
//
import SwiftUI
import FirebaseFirestore
import FirebaseAuth

struct CreateAccountView: View {

    @State private var email = ""
    @State private var name = ""
//    @State private var username = ""
    @State private var password = ""
    @State var emailVerifySheet : Bool = false
    
    @EnvironmentObject var viewModel : AuthViewModal
    
    var isFormValid: Bool {
        !email.isEmpty &&
        !name.isEmpty &&
//        !username.isEmpty &&
        password.count >= 6
    }

    var body: some View {
        VStack {
            
            Spacer()

            // 🔹 Title Section
            VStack(spacing: 8) {
                Text("Create Account")
                    .font(.system(size: 28, weight: .bold))

                Text("Enter your details to get started")
                    .font(.system(size: 15))
                    .foregroundStyle(.gray)
            }
            .padding(.bottom, 32)

            // 🔹 Input Fields
            VStack(spacing: 16) {
                CustomTextFields(
                    label: "Email",
                    text: $email,
                    iconName: "envelope"
                )

//                CustomTextFields(
//                    label: "Username",
//                    text: $username,
//                    iconName: "person"
//                )

                CustomTextFields(
                    label: "Full Name",
                    text: $name,
                    iconName: "person.fill"
                )

                CustomTextFields(
                    label: "Password",
                    text: $password,
                    iconName: "lock",
                    isSecure: true
                )
            }
            .padding(.horizontal)

            // 🔹 Next Button
            // Change the Button action to this:
            Button {
                Task {
                    do {
                        try await viewModel.register(with: email, name: name, password: password)
                        // No need to set a 'showSheet' variable.
                        // ContentView will see userSession != nil and isVerified == false
                        // and automatically show the verification screen.
                        
                        self.emailVerifySheet = true
                    } catch {
                        print("DEBUG: Registration failed with error \(error.localizedDescription)")
                    }
                }
            } label: {
                Text("Next")
                    .font(.system(size: 16, weight: .semibold))
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(isFormValid ? Color.blue : Color.blue.opacity(0.4))
                    .foregroundStyle(.white)
                    .clipShape(.capsule)
            }
            .padding(.horizontal)
            .padding(.top, 28)
            .disabled(!isFormValid)

            Spacer()

            // 🔹 Footer
            Text("By continuing, you agree to our Terms & Privacy Policy")
                .font(.system(size: 12))
                .foregroundStyle(.gray)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 32)
                .padding(.bottom, 20)
        }
        .background(Color.white)
        .ignoresSafeArea(.keyboard)
        .sheet(isPresented: $emailVerifySheet) {
            emailVerificationView().presentationDetents([.medium]).presentationDragIndicator(.visible)
        }
    }
}

#Preview {
    CreateAccountView().environmentObject(AuthViewModal())
}
