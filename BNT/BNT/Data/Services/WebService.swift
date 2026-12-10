//
//  WebService.swift
//  BNT
//
//  Created by Apprenant 89 on 10/12/2026.
//

import Foundation

final class WebService {
    private let session: URLSession

    private var baseURL: String {
        #if targetEnvironment(simulator)
        return "http://127.0.0.1:8080"
        #else
        return "http://172.33.1.38:8080"
        #endif
    }

    init(session: URLSession = URLSession(configuration: .default)) {
        self.session = session
    }

    func apiCall<T: Decodable>(
        endpoint: String,
        method: HTTPMethod = .get,
        queryParams: [String: String]? = nil,
        responseType: T.Type,
        body: (any Encodable)? = nil,
        token: String? = nil
    ) async throws -> T {
        guard var urlComponents = URLComponents(string: baseURL + endpoint) else {
            throw APIError.invalidURL
        }

        if let queryParams {
            urlComponents.queryItems = queryParams.map {
                URLQueryItem(name: $0.key, value: $0.value)
            }
        }

        guard let finalURL = urlComponents.url else {
            throw APIError.invalidURL
        }

        var request = URLRequest(url: finalURL)
        request.httpMethod = method.rawValue

        if let token {
            request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        }

        if let body {
            let encoder = JSONEncoder()
            encoder.dateEncodingStrategy = .iso8601
            request.httpBody = try encoder.encode(body)
            request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        }

        let (data, response) = try await session.data(for: request)

        guard let httpResponse = response as? HTTPURLResponse else {
            throw APIError.serverError("Bad server response.")
        }

        print("\(method.rawValue) \(finalURL.absoluteString) -> \(httpResponse.statusCode)")

        switch httpResponse.statusCode {
        case 200...299:
            let decoder = JSONDecoder()
            decoder.dateDecodingStrategy = .iso8601
            return try decoder.decode(responseType, from: data)

        case 401:
            throw APIError.unauthorized

        default:
            if let vaporError = try? JSONDecoder().decode(VaporErrorResponse.self, from: data) {
                throw APIError.serverError(vaporError.reason)
            }
            throw APIError.serverError("Server error (\(httpResponse.statusCode)).")
        }
    }

    func apiCallVoid(
        endpoint: String,
        method: HTTPMethod = .delete,
        token: String
    ) async throws {
        guard let finalURL = URL(string: baseURL + endpoint) else {
            throw APIError.invalidURL
        }

        var request = URLRequest(url: finalURL)
        request.httpMethod = method.rawValue
        request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")

        let (data, response) = try await session.data(for: request)

        guard let httpResponse = response as? HTTPURLResponse else {
            throw APIError.serverError("Bad server response.")
        }

        switch httpResponse.statusCode {
        case 200...299:
            return
        case 401:
            throw APIError.unauthorized
        default:
            if let vaporError = try? JSONDecoder().decode(VaporErrorResponse.self, from: data) {
                throw APIError.serverError(vaporError.reason)
            }
            throw APIError.serverError("Server error (\(httpResponse.statusCode)).")
        }
    }
}
