//
//  BookView.swift
//  bookshelf
//
//  Created by amr salem helmy on 01/08/2025.
//

import Foundation
import SwiftUI
import SwiftData
public struct BookView: View {
    let book: Book
    @Environment(\.modelContext) private var modelContext
    @State var inWishList: Bool = false
    @State var  inFinishedBooks: Bool = false
    @Query var wishListBooks: [LocalWishListBooks]
    @Query var finishedBooks: [LocalFinishedBooks]
        
    public var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack {
                BookCard(
                    book: book
                    ,imageWidth: 200, imageHeight: 240
                ).padding(.top, 20)
                HStack {
                    Text("Average Rating :")
                    InteractiveRatingView(rating:Int(book.volumeInfo.averageRating ?? 0), maxRating: 5)
                }.padding()
                HStack {
                    Text("Genre :")
                    ForEach(book.volumeInfo.categories ?? [], id: \.self) { category in
                        Text(category).textCase(.uppercase).foregroundColor(.gray)
                    }
                    
                }
                if inWishList == false {
                    PrimaryButton(title: "Add to Wishlist", action: {
                        let titleToMatch = book.volumeInfo.title
                        
                        let descriptor = FetchDescriptor<LocalWishListBooks>(
                            predicate: #Predicate { ($0.title ?? "") == titleToMatch }
                        )
                        
                        do {
                            let existingBooks = try modelContext.fetch(descriptor)
                            if existingBooks.isEmpty {
                                let newBook = LocalWishListBooks(book: book)
                                modelContext.insert(newBook)
                                print("✅ Book added to wishlist successfully")
                                inWishList = true
                            } else {
                                print("⚠️ Book already exists in wishlist")
                            }
                        } catch {
                            print("❌ Failed to check wishlist: \(error.localizedDescription)")
                        }
                    })
                } else {
                    /*@START_MENU_TOKEN@*/EmptyView()/*@END_MENU_TOKEN@*/
                }

                if inFinishedBooks == false {
                    PrimaryButton(title: "Finished Reading", action: {
                        let titleToMatch = book.volumeInfo.title
                        
                        let descriptor = FetchDescriptor<LocalFinishedBooks>(
                            predicate: #Predicate { ($0.title ?? "") == titleToMatch }
                        )
                        
                        do {
                            let existingBooks = try modelContext.fetch(descriptor)
                            if existingBooks.isEmpty {
                                let newBook = LocalFinishedBooks(book: book)
                                modelContext.insert(newBook)
                                print("✅ Book added to wishlist successfully")
                                inFinishedBooks = true
                                
                            } else {
                                print("⚠️ Book already exists in wishlist")
                            }
                        } catch {
                            print("❌ Failed to check wishlist: \(error.localizedDescription)")
                        }
                    })
                } else {
                    /*@START_MENU_TOKEN@*/EmptyView()/*@END_MENU_TOKEN@*/
                }
                
                Text(book.volumeInfo.description ?? "can't get the description").multilineTextAlignment(.center).padding()
                
            }
        }.navigationTitle("Book Details").navigationBarTitleDisplayMode(.inline) .toolbar {
            ToolbarItem(placement: .principal) {
                Text("Book Details")
                    .font(.system(size: 25)).padding(.vertical)
            }
        }.toolbarBackground(Color.gray.opacity(0.05), for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar).onAppear{
                let titleToMatch = book.volumeInfo.title
                if wishListBooks.contains(where: { $0.title == titleToMatch }) {
                    inWishList = true
                }
                if finishedBooks.contains(where: { $0.title == titleToMatch }) {
                    inFinishedBooks = true
                }
                    
                
            }

        
        
        
        Spacer()
    }
}


#Preview {
    NavigationStack {
        BookView(book: Book(id: "", volumeInfo: VolumeInfo(title: "Pride and Prejudic", authors:  [
            "Jane Austen"
        ], imageLinks: ImageLinks(thumbnail: "http://books.google.com/books/content?id=EvqJCGeqKhsC&printsec=frontcover&img=1&zoom=1&source=gbs_api"), averageRating: 3, description: "A provocative portrait of an artist torn between love for his possessive mother and desire for two young beautiful women. It is also the story of Paul Morel's growing into manhood torn by both inner and outer conflict.", categories: ["fiction", "romance", "classics"])))
    }
}
