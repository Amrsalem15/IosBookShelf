//
//  NetworkLayer.swift
//  bookshelf
//
//  Created by amr salem helmy on 03/08/2025.
//

import Foundation
import Combine
import Pulse

enum HTTPMethod: String {
    case get = "GET"
    case post = "POST"
    case put = "PUT"
    case delete = "DELETE"
}

enum APIError: Error {
    case invalidURL
    case responseError
    case decodingError
    case encodingError
}

class NetworkManager {
    static let shared = NetworkManager()
    private init() {}
    
    private let session: URLSessionProtocol = URLSessionProxy(configuration: .default)
  
    
    private func constructRequest(urlString: String, method: HTTPMethod, body: Data? = nil, headers: [String: String]? = nil) -> URLRequest? {
        guard let url = URL(string: urlString) else { return nil }
        var request = URLRequest(url: url)
        request.httpMethod = method.rawValue.uppercased()
        if let body = body {
            request.httpBody = body
            request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        }
        headers?.forEach { request.setValue($1, forHTTPHeaderField: $0) }
        
        // Log request with Pulse
        LoggerStore.shared.storeMessage(
            label: "network",
            level: .debug,
            message: "\(method.rawValue) \(urlString)",
            metadata: ["headers": .string("\(headers ?? [:])")],
            
        )
        
        return request
    }
    
    // MARK: - GET
    func get<T: Decodable>(urlString: String, responseType: T.Type) -> AnyPublisher<T, APIError> {
        guard let request = constructRequest(urlString: urlString, method: .get) else {
            return Fail(error: .invalidURL).eraseToAnyPublisher()
        }
        
        return session.dataTaskPublisher(for: request)
            .handleEvents(receiveOutput: { data, _ in
                LoggerStore.shared.storeMessage(label: "network", level: .info, message: "Response received for GET \(urlString)")
            })
            .map(\.data)
            .decode(type: T.self, decoder: JSONDecoder())
            .mapError { _ in .decodingError }
            .eraseToAnyPublisher()
    }
    

    // MARK: - POST (JSON)
    func post<T: Codable, U: Codable>(urlString: String, body: T, responseType: U.Type) -> AnyPublisher<U, APIError> {
        guard let url = URL(string: urlString) else {
            return Fail(error: APIError.invalidURL).eraseToAnyPublisher()
        }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("x-api-key", forHTTPHeaderField: "reqres-free-v1")
        request.httpBody = try? JSONEncoder().encode(body)
        
        LoggerStore.shared.storeMessage(label: "network", level: .debug, message: "POST \(urlString)")

        return session.dataTaskPublisher(for: request)
            .map(\.data)
            .decode(type: U.self, decoder: JSONDecoder())
            .mapError { _ in .decodingError }
            .eraseToAnyPublisher()
    }

    // MARK: - PUT
    func put<T: Decodable, U: Encodable>(urlString: String, body: U, responseType: T.Type) -> AnyPublisher<T, APIError> {
        guard let encodedBody = try? JSONEncoder().encode(body),
              let request = constructRequest(urlString: urlString, method: .put, body: encodedBody)
        else {
            return Fail(error: .encodingError).eraseToAnyPublisher()
        }
        
        LoggerStore.shared.storeMessage(label: "network", level: .debug, message: "PUT \(urlString)")

        return session.dataTaskPublisher(for: request)
            .map(\.data)
            .decode(type: T.self, decoder: JSONDecoder())
            .mapError { _ in .decodingError }
            .eraseToAnyPublisher()
    }
    
    // MARK: - DELETE
    func delete<T: Decodable>(urlString: String, responseType: T.Type) -> AnyPublisher<T, APIError> {
        guard let request = constructRequest(urlString: urlString, method: .delete) else {
            return Fail(error: .invalidURL).eraseToAnyPublisher()
        }
        
        LoggerStore.shared.storeMessage(label: "network", level: .debug, message: "DELETE \(urlString)")

        return session.dataTaskPublisher(for: request)
            .map(\.data)
            .decode(type: T.self, decoder: JSONDecoder())
            .mapError { _ in .decodingError }
            .eraseToAnyPublisher()
    }
}
