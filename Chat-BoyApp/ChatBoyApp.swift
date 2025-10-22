//
//  Chat_BoyAppApp.swift
//  Chat-BoyApp
//
//  Created by Griselda Bassette on 10/20/25.
//

import SwiftUI

@main
struct Chat_BoyAppApp: App {
    @StateObject var auth = AuthViewModel()
    
    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(auth)
        }
    }
}
