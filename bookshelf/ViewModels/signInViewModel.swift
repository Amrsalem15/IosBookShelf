//
//  signInViewModel.swift
//  bookshelf
//
//  Created by amr salem helmy on 07/08/2025.
//

import Combine
import Foundation

class SignInViewModel: ObservableObject {
     let repo : SignInAndRegisterRepo
    init(repo: SignInAndRegisterRepo = SignInAndRegisterRepo()) {
        self.repo = repo
    }
    private var cancellables = Set<AnyCancellable>()
    var loginResponse: LoginResponse?
    @Published var isLoading = false
    @Published var canLogin = false
    func signIn(username: String, password: String) {
        let request = User(username: username, password: password, avatar: nil)
        self.isLoading = true
        print("Signing in with user: \(request)")
        repo.login(email: username, password: password)
            .sink(receiveCompletion: { completion in
                switch completion {
                case .finished:
                self.isLoading = false
                   

                case .failure(let error):
                    print("Failed sign in: \(error)")
                
                    
                }
            }, receiveValue: { loginResponse in
                DispatchQueue.main.async {
                    print("User signed in: \(loginResponse)")
                    self.loginResponse = loginResponse
                    self.canLogin = loginResponse != nil
                }
            })
            .store(in: &cancellables)
    }
}

