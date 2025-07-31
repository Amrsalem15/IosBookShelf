//
//  SignInRepo.swift
//  bookshelf
//
//  Created by amr salem helmy on 07/08/2025.
//

import Combine
import Foundation

class SignInAndRegisterRepo {
    var cancellables = Set<AnyCancellable>()
    struct LoginRequest: Codable {
        let email: String
        let password: String
    }

    func login(email: String, password: String) -> AnyPublisher<
        LoginResponse, APIError
    > {
        let url = "https://reqres.in/api/login"
        let body = LoginRequest(
            email: "eve.holt@reqres.in",
            password: "cityslicka"
        )
        return NetworkManager.shared.post(
            urlString: url,
            body: body,
            responseType: LoginResponse.self
        )
    }

}
