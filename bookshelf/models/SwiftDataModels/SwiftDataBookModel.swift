//
//  SwiftDataBookModel.swift
//  bookshelf
//
//  Created by amr salem helmy on 04/08/2025.
//

import Foundation
import SwiftData

@Model
class LocalWishListBooks {
    var id: UUID
    var title: String?
    var authors: [String]?
    var imageUrl: String?
    var averageRating: Double?
    var descriptions: String?
    var categories: [String]?
    
    init(id: UUID = UUID(), title: String?, authors:[String]?, imageUrl: String?, averageRating: Double? , descriptions: String?, categories: [String]?) {
        self.id = id
        self.title = title
        self.authors = authors
        self.imageUrl = imageUrl
        self.averageRating = averageRating
        self.descriptions = descriptions
        self.categories = categories
        
    }
    
    convenience init(book: Book) {
        self.init(title: book.volumeInfo.title, authors: book.volumeInfo.authors ?? [], imageUrl: book.volumeInfo.imageLinks?.thumbnail,
                  averageRating: book.volumeInfo.averageRating ?? 0, descriptions: book.volumeInfo.description, categories: book.volumeInfo.categories ?? [])
    }
}


