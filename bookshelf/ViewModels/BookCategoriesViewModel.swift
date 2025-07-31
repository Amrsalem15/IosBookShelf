//
//  BookCategoriesViewModel.swift
//  bookshelf
//
//  Created by amr salem helmy on 04/08/2025.
//

import Foundation
import Combine

class BookCategoriesViewModel: ObservableObject {
    private let repo : BookRepo
    init(repo: BookRepo) {
        self.repo = repo
        
    }
    private var cancellables = Set<AnyCancellable>()
    @Published var books: [Book] = []
    @Published var isDoneLoading = false
    func fetchBooksByCategory(category: String) {
        repo.fetchByCategory(category)
            .receive(on: DispatchQueue.main)
            .sink{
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
        
    }}
