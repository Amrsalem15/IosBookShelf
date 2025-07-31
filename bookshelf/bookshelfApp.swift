//
//  bookshelfApp.swift
//  bookshelf
//
//  Created by amr salem helmy on 31/07/2025.
//

import SwiftData
import SwiftUI

@main
struct bookshelfApp: App {
    @AppStorage("isSignedIn") private var isSignedIn = false

    var body: some Scene {
        WindowGroup {
            if isSignedIn {
                ContentView(isSignedIn: $isSignedIn)
            } else {
                SignInPage(isSignedIn: $isSignedIn)
            }
        }.modelContainer(for: [
            LocalWishListBooks.self, LocalFinishedBooks.self,
        ])
    }
}
