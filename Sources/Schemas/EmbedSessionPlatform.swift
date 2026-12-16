import Foundation

/// What the session was opened for.
public enum EmbedSessionPlatform: String, Codable, Hashable, CaseIterable, Sendable {
    case web
    case webview
}