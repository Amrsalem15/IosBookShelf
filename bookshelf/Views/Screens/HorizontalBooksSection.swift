//
//  HorizontalBooksSection.swift
//  bookshelf
//
//  Created by amr salem helmy on 04/08/2025.
//


import Foundation
import SwiftUI

struct HorizontalBooksSection: View {
    let categoriesTitle: String
    var booksArray: [Book]
    var hasDeleteButton: Bool = false
    var isFinished: Bool = false
    var body: some View {
        VStack(alignment: .leading) {
            Text(categoriesTitle)
                .font(.system(size: 25))
                .padding(.horizontal)
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(booksArray) { book in
                        NavigationLink(destination: BookView(book: book)) {
                            
                            BookCard(
                                book: book,
                                hasDeleteButton: hasDeleteButton
                                ,isFinished: self.isFinished
                            )
                        }
                        .buttonStyle(PlainButtonStyle())
                    }
                }
                .padding(.horizontal)
            }
        }
    }
}
