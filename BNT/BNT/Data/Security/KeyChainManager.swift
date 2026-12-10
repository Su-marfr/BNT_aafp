//
//  KeyChainManager.swift
//  BNT
//
//  Created by Apprenant 89 on 10/12/2026.
//

import Foundation
import Security

enum KeychainError: Error {
    case saveError(OSStatus)
    case retrieveError(OSStatus)
    case failToExtractInfo
    case deleteError(OSStatus)
}

struct KeychainManager {
    private static let accountName = "BNTJWT"

    static func save(token: String) throws {
        try delete()

        let tokenData = Data(token.utf8)
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: accountName,
            kSecValueData as String: tokenData
        ]

        let status = SecItemAdd(query as CFDictionary, nil)
        guard status == errSecSuccess else {
            throw KeychainError.saveError(status)
        }
    }

    static func read() throws -> String? {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: accountName,
            kSecReturnData as String: true,
            kSecMatchLimit as String: kSecMatchLimitOne
        ]

        var result: AnyObject?
        let status = SecItemCopyMatching(query as CFDictionary, &result)

        guard status != errSecItemNotFound else {
            return nil
        }

        guard status == errSecSuccess else {
            throw KeychainError.retrieveError(status)
        }

        guard let tokenData = result as? Data else {
            throw KeychainError.failToExtractInfo
        }

        return String(data: tokenData, encoding: .utf8)
    }

    static func delete() throws {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: accountName
        ]

        let status = SecItemDelete(query as CFDictionary)
        guard status == errSecSuccess || status == errSecItemNotFound else {
            throw KeychainError.deleteError(status)
        }
    }
}
