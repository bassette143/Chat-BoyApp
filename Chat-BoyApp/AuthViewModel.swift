//
//  AuthViewModel.swift
//  Chat-BoyApp
//
//  Created by Griselda Bassette on 10/20/25.
//
import SwiftUI
import Combine

final class AuthViewModel: ObservableObject {
    //users input
    @Published var email: String = ""
    @Published var password: String = ""
    
    // tracks user if logged in
    @AppStorage("auth.isAuthenticated") var isAuthenticated: Bool = false
    
    //error message if something goes wrong
    
    @Published var errorMessage: String? = nil
    
    //Validation: emailmust not be empty and password must be 4+ chars
    var canSignIn: Bool {
        !email.trimmingCharacters(in: .whitespaceAndNewlines).isEmpty &&
        password.count >= 4
    }
    //sign-in (demo version)
    func signIn() {
        errorMessage = nil
        guard canSignIn else {
            errorMessage = "Enter a valid email and a 4+ character password."
            return
        }
        isAuthenticated = true
    }
    func signOut() {
        isAuthenticated = false
        email = ""
        password = ""
        
    }
}

