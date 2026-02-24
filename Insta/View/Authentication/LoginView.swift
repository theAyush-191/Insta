//
//  LoginView.swift
//  Insta
//
//  Created by Ayush Singh on 04/02/26.
//

import SwiftUI
import Lottie

struct LoginView: View {
    @State var email : String = "ayush123.znr@gmail.com"
    @State var password : String = "111111"
    
    @State var createAccountSheet:Bool = false
    @State var forgotPasswordSheet:Bool = false
    @State var emailVerifySheet:Bool = false
    
    
    @EnvironmentObject var viewModal:AuthViewModal
    
    var isValid:Bool{
        !email.isEmpty && !password.isEmpty && password.count > 5
    }
    
    var body: some View {
        VStack(spacing:20){
            Spacer()
            VStack(spacing: 0){
                LottieView(animation: .named("instagram.json")).playbackMode(.playing(.toProgress( 1, loopMode: .playOnce))).frame(width:100,height: 100)
                
                Text("Instagram").font(.custom("FONTSPRINGDEMO-BlueVinylRegular", size: 50))
            }
            Spacer()
            
            VStack(spacing: 8) {
                Text("Log in Account")
                    .font(.system(size: 28, weight: .bold))

                Text("Enter your details to continue")
                    .font(.system(size: 15))
                    .foregroundStyle(.gray)
            }
            
            CustomTextFields(label:"Email", text:$email,iconName: "person")
          
            CustomTextFields(label: "Password", text: $password,iconName: "lock", isSecure: true)
            
            Button(action:{
                Task{
                    do{
                        
                    let result = try await viewModal.login(with: email, password: password)
                        
                        if !result {
                            emailVerifySheet = true
                        }
                        
                    }catch{
                        print(error.localizedDescription)
                    }
                    
                }
            }){
                capsuleStyleText(text: "Log in",foreColor: .white,backColor: .blue)
            }.disabled(!isValid)
            
            Button("Forgot password?"){
                forgotPasswordSheet = true
            }.font(.system(size: 20,weight: .semibold)).tint(.black)
            
            Spacer()
            
            Button(action:{
                createAccountSheet = true
            }){
                capsuleBorderStyleText(text: "Create",foreColor: .blue,cornerRadius: 30)
            }
            
            
        }
        .onAppear {
                    if viewModal.userSession != nil && !viewModal.isVerified {
                        emailVerifySheet = true
                    }
                }
        .sheet(isPresented: $createAccountSheet) {
            CreateAccountView().presentationDragIndicator(.visible).presentationDetents([.large])
        }
        .sheet(isPresented: $forgotPasswordSheet) {
                ForgotPasswordView().presentationDragIndicator(.visible).presentationDetents([.medium])
        }.sheet(isPresented: $emailVerifySheet) {
            emailVerificationView().presentationDragIndicator(.visible).presentationDetents([.medium])
        }
        
    }
}

#Preview {
    LoginView().environmentObject(AuthViewModal())
}
