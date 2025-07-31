//
//  CategoriesPage.swift
//  bookshelf
//
//  Created by amr salem helmy on 01/08/2025.
//

import Foundation
import SwiftUI

public struct CategoriesPage: View {
    var selectedCategory: String
    @StateObject private var bookCategoriesViewModel = BookCategoriesViewModel(repo: BookRepo())
    
    public var body: some View {
        ZStack {
            Image("Login 2").resizable()
            
            VStack {
                ScrollView(.vertical, showsIndicators: false) {
                    Grid{
                        if bookCategoriesViewModel.isDoneLoading {
                                let columns = [
                                    GridItem(.flexible()),
                                    GridItem(.flexible())
                                ]
                                
                                LazyVGrid(columns: columns, spacing: 16) {
                                    ForEach(bookCategoriesViewModel.books, id: \.id) { book in
                                        NavigationLink(destination: BookView(book:book)) {
                                            BookCard(
                                                book: book
                                            )
                                        }
                                        
                                    }
                                }
                                
                            
                                
                        }
                      
                        
                    }
                    
                }
                
                
            }.padding(.top).onAppear(perform: {
            bookCategoriesViewModel.fetchBooksByCategory(category: selectedCategory)
                
            }).toolbar {
                ToolbarItem(placement: .principal) {
                    Text(selectedCategory.uppercased().replacingOccurrences(of: "_", with: " "))
                        .font(.system(size: 25)).padding(.vertical)
                }
            }.navigationBarTitleDisplayMode(.inline)
                .toolbarBackground(Color.gray.opacity(0.05), for: .navigationBar)
                .toolbarBackground(.visible, for: .navigationBar)

           
            
        }
    }

    
        
}
#Preview {
    NavigationStack {
        CategoriesPage(selectedCategory: "fantasy")
    }
}
