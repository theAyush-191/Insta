//
//  Untitled.swift
//  Insta
//
//  Created by Ayush Singh on 02/02/26.
//
import SwiftUI

extension UIApplication{
    func endEditing(){
        sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
    }
}
