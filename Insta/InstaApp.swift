//
//  InstaApp.swift
//  Insta
//
//  Created by Ayush Singh on 31/01/26.
//

import SwiftUI
import Combine
import Firebase

class AppDelegate: NSObject, UIApplicationDelegate {
  func application(_ application: UIApplication,
                   didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil) -> Bool {
    FirebaseApp.configure()

    return true
  }
}


@main
struct InstaApp: App {
    
    @UIApplicationDelegateAdaptor(AppDelegate.self) var delegate
    @StateObject var viewModal = AuthViewModal()
    
    var body: some Scene {
        WindowGroup {
            ContentView().environmentObject(viewModal)
        }
    }
}

