import Foundation

/// Where the session will run. `web` for an iframe, `webview` for a mobile app. There is no default: each one requires a different field below.
public enum PostEmbedSessionsRequestPlatform: String, Codable, Hashable, CaseIterable, Sendable {
    case web
    case webview
}