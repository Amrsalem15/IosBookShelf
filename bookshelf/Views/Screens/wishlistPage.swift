//
//  FinishedBooks.swift
//  bookshelf
//
//  Created by amr salem helmy on 01/08/2025.
//

import Foundation
import SwiftUI
import SwiftData
public struct wishlistPage: View {
    @Query var wishlistBooks: [LocalWishListBooks]
    public var body: some View {
            ZStack {
                Image("Login 2").resizable()
                VStack{
                    
                    ScrollView(.vertical, showsIndicators: false) {
                        if wishlistBooks.count != 0 {
                            let columns = [
                                GridItem(.flexible()),
                                GridItem(.flexible())
                            ]
                            
                            LazyVGrid(columns: columns, spacing: 16) {
                                ForEach(wishlistBooks, id: \.id) { book in
                                    NavigationLink(destination: BookView(book: Book(wishList: book))) {
                                        BookCard(
                                            book: Book(wishList: book),hasDeleteButton: true
                                        )
                                    }
                                    
                                }
                            }
                            
                        }else{
                            Text("No Wishlist Books")
                                .font(.system(size: 25))
                            
                        }
                        
                    }
                }.padding(.top)
            }.toolbar {
               
                ToolbarItem(placement: .principal) {
                    Text("My Wishlist").font(.system(size:30))
                    
                }
            }.navigationBarTitleDisplayMode(.inline)
                .toolbarBackground(Color.gray.opacity(0.05), for: .navigationBar)
                .toolbarBackground(.visible, for: .navigationBar)
        
    }
}


#Preview {
    NavigationStack {
        wishlistPage()
    }
}
