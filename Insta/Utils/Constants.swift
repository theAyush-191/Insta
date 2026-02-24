//
//  Constants.swift
//  Insta
//
//  Created by Ayush Singh on 08/02/26.
//
import FirebaseFirestore

let User_Collection = Firestore.firestore().collection("users")
let Username_Collection = Firestore.firestore().collection("usernames")
let Followers_Collection = Firestore.firestore().collection("followers")
let Following_Collection = Firestore.firestore().collection("followings")
let Post_Collection = Firestore.firestore().collection("posts")
let Notification_Collection = Firestore.firestore().collection("notifications")
