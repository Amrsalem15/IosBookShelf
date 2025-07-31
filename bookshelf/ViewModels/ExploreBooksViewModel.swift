//
//  ExploreBooksViewModel.swift
//  bookshelf
//
//  Created by amr salem helmy on 03/08/2025.
//

import Foundation
import Combine

class ExploreBooksViewModel : ObservableObject {
    private let repo : BookRepo
    init(repo: BookRepo) {
        self.repo = repo
        
    }
    @Published var isDoneLoading: Bool = false
    private var cancellables = Set<AnyCancellable>()
    @Published var books: [Book] = []
    func fetchBooks(){
        repo.fetchExploredBooks()
            .receive(on: DispatchQueue.main).sink{
            completion in
            switch completion {
            case .finished:
                    
                self.isDoneLoading = true
            case .failure(let error):
                print("Failed to fetch books: \(error)")
            }
        } receiveValue: { [weak self] response in
            self?.books = response
            print("Fetched books: \(response.first?.volumeInfo.imageLinks?.thumbnail ?? "No thumbnail")")
        }.store(in: &cancellables)
        
        
        print("Fetched books: \(books.first?.volumeInfo.imageLinks?.thumbnail ?? "No thumbnail")")
    }
    
    
    
}

