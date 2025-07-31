//
//  booksModel.swift
//  bookshelf
//
//  Created by amr salem helmy on 03/08/2025.
//

import Foundation

struct BooksResponse: Decodable {
    let items: [Book]
}

struct Book: Decodable,Identifiable {
    let id: String
    let volumeInfo: VolumeInfo
}

struct VolumeInfo: Decodable {
    let title: String
    let authors: [String]?
    let imageLinks: ImageLinks?
    let averageRating: Double?
    let description: String?
    let categories: [String]?



}

struct ImageLinks: Decodable {
    let thumbnail: String?
}
extension Book {
    init(finishedBook: LocalFinishedBooks) {
        self.id = finishedBook.id.uuidString
        self.volumeInfo = VolumeInfo(
            title: finishedBook.title ?? "Unknown Title",
            authors: finishedBook.authors  ?? ["Unknown Author"],
            imageLinks: ImageLinks(thumbnail: finishedBook.imageUrl ?? ""),
            averageRating: finishedBook.averageRating ?? 0.0,
            description: finishedBook.descriptions ?? "No Description",
            categories: finishedBook.categories
        )
    }
}

extension Book {
    init(wishList: LocalWishListBooks) {
        self.id = wishList.id.uuidString
        self.volumeInfo = VolumeInfo(
            title: wishList.title ?? "Unknown Title",
            authors: wishList.authors  ?? ["Unknown Author"],
            imageLinks: ImageLinks(thumbnail: wishList.imageUrl ?? ""),
            averageRating: wishList.averageRating ?? 0.0,
            description: wishList.descriptions ?? "No Description",
            categories: wishList.categories
        )
    }
}
