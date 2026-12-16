import Foundation

/// The language the embed opens in. Defaults to the customer's browser.
public enum PostEmbedSessionsRequestLocale: String, Codable, Hashable, CaseIterable, Sendable {
    case ar
    case en
}