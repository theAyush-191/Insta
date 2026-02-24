import SwiftUI
import Combine
import Firebase
import FirebaseAuth
import FirebaseFirestore

@MainActor
class AuthViewModal: ObservableObject {
    
    @Published var userSession: FirebaseAuth.User?
    @Published var currentUser: User?
    @Published var isVerified: Bool = false
    
//    var shared = AuthViewModal.self
    
    init() {
        userSession = Auth.auth().currentUser
        if let user = userSession {
            isVerified = user.isEmailVerified
            if isVerified {
                Task { try? await fetchUser() }
            }
        }
    }
    
    func register(with email: String, name: String, password: String) async throws {
        let result = try await Auth.auth().createUser(withEmail: email, password: password)
        let uid = result.user.uid
        let db = Firestore.firestore()
        
        do {
            var username = ""
            var success = false

            while !success {
                username = generateRandomUsername().lowercased()

                // Transaction must be synchronous inside the closure
                let transactionResult = try await db.runTransaction { (transaction, errorPointer) -> Any? in
                    let usernameRef = Username_Collection.document(username)
                    let userRef = User_Collection.document(uid)

                    let usernameDoc: DocumentSnapshot
                    do {
                        usernameDoc = try transaction.getDocument(usernameRef)
                    } catch {
                        return nil
                    }

                    if usernameDoc.exists {
                        let error = NSError(domain: "AppError", code: 409, userInfo: [NSLocalizedDescriptionKey: "Username taken"])
                        errorPointer?.pointee = error
                        return nil
                    }

                    let data: [String: Any] = [
                        "bio": "",
                        "email": email,
                        "name": name,
                        "username": username,
                        "username_lowercase": username,
                        "profileURL": "",
                        "createdAt": Timestamp()
                    ]
                    
                    transaction.setData(["uid": uid], forDocument: usernameRef)
                    transaction.setData(data, forDocument: userRef)
                    return true
                }

                if let ok = transactionResult as? Bool, ok == true {
                    success = true
                }
            }
            
            try await result.user.sendEmailVerification()
            self.userSession = result.user
            self.isVerified = false
            
        } catch {
            // Clean up Auth user if Firestore write fails
            try? await result.user.delete()
            throw error
        }
    }
    
    func login(with email: String, password: String) async throws -> Bool {
        let result = try await Auth.auth().signIn(withEmail: email, password: password)
        self.userSession = result.user
        self.isVerified = result.user.isEmailVerified
        
        if isVerified {
            try await fetchUser()
            return true
        }
        return false
    }
    
    func signout() throws {
        try Auth.auth().signOut()
        self.userSession = nil
        self.currentUser = nil
    }
    
    func fetchUser() async throws {
        guard let uid = userSession?.uid else { return }
        self.currentUser = try await User_Collection.document(uid).getDocument(as: User.self)
    }
    
    func checkVerification() async -> Bool{
        guard let user = Auth.auth().currentUser else { return false }
        try? await user.reload()
        
        self.isVerified = user.isEmailVerified
        if isVerified {
            self.userSession = user
            try? await fetchUser()
            return true
        }else{
            return false
        }
    }
    
    func resendEmail() {
        Auth.auth().currentUser?.sendEmailVerification()
    }
    
    func generateRandomUsername() -> String {
        let letters = "abcdefghijklmnopqrstuvwxyz0123456789"
        let random = String((0..<6).map { _ in letters.randomElement()! })
        return "user_\(random)"
    }
}
