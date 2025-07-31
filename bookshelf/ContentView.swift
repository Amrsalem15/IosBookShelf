//
//  ContentView.swift
//  bookshelf
//
//  Created by amr salem helmy on 31/07/2025.
//

import PulseUI
import SwiftUI

struct ContentView: View {
    @Binding var isSignedIn: Bool
    var body: some View {
        TabView {
            NavigationStack { ExploreBooks() }
                .tabItem {
                    Image(systemName: "house")
                    Text("Home")
                }

            NavigationStack { FinishedBooks() }
                .tabItem {
                    Image(systemName: "checkmark")
                    Text("Finished")
                }

            NavigationStack { SearchScreen() }
                .tabItem {
                    Image(systemName: "magnifyingglass")
                    Text("Search")
                }

            NavigationStack { wishlistPage() }
                .tabItem {
                    Image(systemName: "heart")
                    Text("Wishlist")
                }

            NavigationStack {
                NavigationLink(destination: ConsoleView()) {
                    VStack(alignment: .center) {

                        Button(action: {
                            isSignedIn = false
                        }) {
                            Text("Sign Out")
                            Image(
                                systemName: "rectangle.portrait.and.arrow.right"
                            )

                        }

                    }

                    .navigationTitle("Settings")
                }
            }
            .tabItem {
                Image(systemName: "gear")
                Text("Settings")
            }
        }
    }
}

#Preview {
    ContentView(isSignedIn: .constant(false))
}
