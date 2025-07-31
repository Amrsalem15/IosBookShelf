//
//  SearchScreen.swift
//  bookshelf
//
//  Created by amr salem helmy on 05/08/2025.
//

import Foundation
import SwiftUI

public struct SearchScreen: View {
    @StateObject private var searchViewModel = SearchViewModel(repo: BookRepo())
    @FocusState private var isSearchFocused: Bool

    public var body: some View {

            ZStack {
                Image("Login 2")
                    .resizable()
                    .ignoresSafeArea()
                    .allowsHitTesting(false) // ✅ This makes sure the image doesn't block the search bar

                let columns = [
                    GridItem(.flexible()),
                    GridItem(.flexible()),
                ]
               
                if searchViewModel.isDoneLoading || searchViewModel.searchText.isEmpty || searchViewModel.results.isEmpty {
                    ScrollView(.vertical, showsIndicators: false) {
                        LazyVGrid(columns: columns, spacing: 16) {
                            ForEach(searchViewModel.results, id: \.id) { book in
                                NavigationLink(destination: BookView(book: book)) {
                                    BookCard(book: book)
                                }
                            }
                        }
                    }
                } else {
                    ProgressView("Loading...")
                }
            }
            .searchable(
                text: $searchViewModel.searchText,
                prompt: "Search for books"
            )

                
            
        }
    }



#Preview {
    NavigationStack {
        SearchScreen()
    }
}
