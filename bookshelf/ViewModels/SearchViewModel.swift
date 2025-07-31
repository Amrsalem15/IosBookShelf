import Combine
import Foundation

class SearchViewModel: ObservableObject {
    @Published var searchText: String = ""
    @Published var results: [Book] = []
    @Published var isDoneLoading = false

    private var cancellables = Set<AnyCancellable>()
    private let repo: BookRepo

    init(repo: BookRepo) {
        self.repo = repo

        $searchText
            .debounce(for: .milliseconds(300), scheduler: DispatchQueue.main)
            .removeDuplicates()
            .sink { [weak self] text in
                guard let self = self else { return }
                if !text.isEmpty {
                    self.isDoneLoading = false
                    self.searchBooks(searchText: text)
                } else {
                    self.results = []
                }
            }
            .store(in: &cancellables)
    }

    func searchBooks(searchText: String) {
        repo.fetchBooksByName(name: searchText)
            .receive(on: DispatchQueue.main)
            .sink(
                receiveCompletion: { completion in
                    switch completion {
                    case .finished:
                        self.isDoneLoading = true
                    case .failure(let error):
                        print("Failed to fetch books: \(error)")
                    }
                },
                receiveValue: { [weak self] response in
                    self?.results = response
                    print("Fetched books: \(response.first?.volumeInfo.imageLinks?.thumbnail ?? "No thumbnail")")
                }
            )
            .store(in: &cancellables)
    }
}
