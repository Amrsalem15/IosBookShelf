//
//  ExploreBooks.swift
//  bookshelf
//
//  Created by amr salem helmy on 01/08/2025.
//

import Foundation
import SwiftUI
import SwiftData

struct ExploreBooks: View {
    
    @StateObject private var exploreBooksViewModel = ExploreBooksViewModel(repo: BookRepo())
    @Query var finishedBooks: [LocalFinishedBooks]
    @Query var wishListBooks: [LocalWishListBooks]
    
    var body: some View {
            ZStack {
                Image("Login 2")
                    .resizable()
                    .ignoresSafeArea()
                
                VStack {
                    if exploreBooksViewModel.isDoneLoading {
                        ScrollView(.vertical, showsIndicators: false) {
                            VStack {
                                
                                
                                
                                
                                HorizontalBooksSection(categoriesTitle: "Recommended",booksArray: exploreBooksViewModel.books)
                                HorizontalBooksSection(categoriesTitle: "My Books", booksArray: finishedBooks.map { Book(finishedBook: $0)},hasDeleteButton: true,isFinished: true)
                                HorizontalBooksSection(categoriesTitle: "WishList", booksArray: wishListBooks.map{
                                    Book(wishList: $0)
                                },hasDeleteButton: true)
                                
                                Text("Categories")
                                    .font(.system(size: 25))
                                    .padding(.horizontal)
                                
                                CategoriesGridView()
                            }
                        }
                    }
                    else{
                        ProgressView("Loading Books...")
                            .progressViewStyle(CircularProgressViewStyle(tint: Color.black))
                            
                    }
                    Spacer()
                }.padding(.top)
            }.toolbar {
                ToolbarItem(placement: .principal) {
                    Text("Explore Books")
                        .font(.system(size: 25)).padding(.vertical)
                }
            }.navigationBarTitleDisplayMode(.inline)
                .toolbarBackground(Color.gray.opacity(0.05), for: .navigationBar)
                .toolbarBackground(.visible, for: .navigationBar)

        .onAppear(perform: {
            exploreBooksViewModel.fetchBooks()
        })
    }
}




#Preview {
    ExploreBooks()
}
//struct HalfCircle: Shape {
//    func path(in rect: CGRect) -> Path {
//        var path = Path()
//        path.addArc(center: CGPoint(x: rect.midX, y: rect.midY), radius: rect.width/2, startAngle: .degrees(180), endAngle: .degrees(0), clockwise: true)
//        return path
//
//    }
//}




