//
//  BooksRepo.swift
//  bookshelf
//
//  Created by amr salem helmy on 03/08/2025.
//

import Foundation
import Combine
class BookRepo{
    var cancellables = Set<AnyCancellable>()

    func fetchExploredBooks() -> AnyPublisher<[Book], APIError> {
        let firstCategory:String = Constants.categories.randomElement()!
        let secondCategory:String = Constants.categories.randomElement()!
        let thirdCategory:String = Constants.categories.randomElement()!

        let fictionPublisher = NetworkManager.shared
            .get(urlString: "https://www.googleapis.com/books/v1/volumes?q=subject:\(firstCategory)&orderBy=relevance&maxResults=10", responseType: BooksResponse.self)
            .map { $0.items }
            .mapError { _ in APIError.responseError  }
            .eraseToAnyPublisher()
        
        let sciencePublisher = NetworkManager.shared
            .get(urlString: "https://www.googleapis.com/books/v1/volumes?q=subject:\(secondCategory)&orderBy=relevance&maxResults=10", responseType: BooksResponse.self)
            .map { $0.items }
            .mapError {_ in APIError.responseError }
            .eraseToAnyPublisher()
        
        let romancePublisher = NetworkManager.shared
            .get(urlString: "https://www.googleapis.com/books/v1/volumes?q=subject:\(thirdCategory) &orderBy=relevance&maxResults=10", responseType: BooksResponse.self)
            .map { $0.items }
            .mapError { _ in APIError.responseError }
            .eraseToAnyPublisher()
        return Publishers.Merge3(fictionPublisher, sciencePublisher, romancePublisher)
            .flatMap { books in
                Just(books)
                    .setFailureType(to: APIError.self)
            }
            .collect()
            .map { $0.flatMap { $0 } }
            .eraseToAnyPublisher()
       
    }

    func fetchByCategory(_ category: String) -> AnyPublisher<[Book], APIError> {
        let url = "https://www.googleapis.com/books/v1/volumes?q=subject:\(category)&orderBy=relevance&maxResults=10"
        print("Fetching books for category: \(category)")
        print("URL: \(url)")
        return NetworkManager.shared
            .get(urlString: url, responseType: BooksResponse.self) .map { $0.items }
            .mapError { _ in APIError.responseError }
            .eraseToAnyPublisher()
    }

    func fetchBooksByName(name: String) -> AnyPublisher<[Book], APIError> {
        let url = "https://www.googleapis.com/books/v1/volumes?q=\(name)"
        print("Searching for books: \(name)")
        print("URL: \(url)")
        return NetworkManager.shared
            .get(urlString: url, responseType: BooksResponse.self)
            .map { $0.items }
            .mapError { _ in APIError.responseError }
            .eraseToAnyPublisher()
    }


}
