//
//  APIError.swift
//  BNT
//
//  Created by Apprenant 89 on 10/12/2026.
//

import Foundation

struct VaporErrorResponse: Decodable {
    let reason: String
}

enum APIError: LocalizedError {
    case invalidURL
    case unauthorized
    case serverError(String)
    case decodingError

    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid server URL."
        case .unauthorized:
            return "Session expired. Please log in again."
        case .serverError(let message):
            return message
        case .decodingError:
            return "Unable to read server response."
        }
    }
}
