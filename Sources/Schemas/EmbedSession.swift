import Foundation

public struct EmbedSession: Codable, Hashable, Sendable {
    /// The session id, for reading it back later.
    public let id: Int?
    /// The quote request the embed was opened on. Yours to keep; you never send it back.
    public let quoteRequestId: Int?
    /// What the session was opened for.
    public let platform: EmbedSessionPlatform?
    /// Put this in an iframe or a WebView. Belongs to one customer and expires after an hour.
    public let embedUrl: String?
    /// When the URL stops working.
    public let expiresAt: Date?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: Int? = nil,
        quoteRequestId: Int? = nil,
        platform: EmbedSessionPlatform? = nil,
        embedUrl: String? = nil,
        expiresAt: Date? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.quoteRequestId = quoteRequestId
        self.platform = platform
        self.embedUrl = embedUrl
        self.expiresAt = expiresAt
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decodeIfPresent(Int.self, forKey: .id)
        self.quoteRequestId = try container.decodeIfPresent(Int.self, forKey: .quoteRequestId)
        self.platform = try container.decodeIfPresent(EmbedSessionPlatform.self, forKey: .platform)
        self.embedUrl = try container.decodeIfPresent(String.self, forKey: .embedUrl)
        self.expiresAt = try container.decodeIfPresent(Date.self, forKey: .expiresAt)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.id, forKey: .id)
        try container.encodeIfPresent(self.quoteRequestId, forKey: .quoteRequestId)
        try container.encodeIfPresent(self.platform, forKey: .platform)
        try container.encodeIfPresent(self.embedUrl, forKey: .embedUrl)
        try container.encodeIfPresent(self.expiresAt, forKey: .expiresAt)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case quoteRequestId = "quote_request_id"
        case platform
        case embedUrl = "embed_url"
        case expiresAt = "expires_at"
    }
}