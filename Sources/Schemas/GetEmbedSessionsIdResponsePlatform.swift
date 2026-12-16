import Foundation

/// What the session was opened for.
public enum GetEmbedSessionsIdResponsePlatform: String, Codable, Hashable, CaseIterable, Sendable {
    case web
    case webview
}