//
//  ContentView.swift
//  Insta
//
//  Created by Ayush Singh on 31/01/26.
//

import SwiftUI
struct ContentView: View {
    @EnvironmentObject var viewModel: AuthViewModal
    var body: some View {
        Group {
            if viewModel.userSession != nil && viewModel.isVerified {
                MainTabsView()
                }else {
                    LoginView()
            }
        }
    }
}
#Preview {
    ContentView().environmentObject(AuthViewModal())
}
