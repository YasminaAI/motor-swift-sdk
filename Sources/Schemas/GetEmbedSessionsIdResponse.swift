import Foundation

public struct GetEmbedSessionsIdResponse: Codable, Hashable, Sendable {
    /// The session id, for reading it back later.
    public let id: Int?
    /// The quote request the embed was opened on. Yours to keep; you never send it back.
    public let quoteRequestId: Int?
    /// What the session was opened for.
    public let platform: GetEmbedSessionsIdResponsePlatform?
    /// Put this in an iframe or a WebView. Belongs to one customer and expires after an hour.
    public let embedUrl: String?
    /// When the URL stops working.
    public let expiresAt: Date?
    /// The site allowed to frame it. Null for a webview.
    public let parentOrigin: Nullable<String>?
    /// Where the app is reopened. Null for the web.
    public let deepLink: Nullable<String>?
    public let locale: Nullable<String>?
    /// Whether the URL has stopped working.
    public let expired: Bool?
    /// When the customer first opened it, if they have.
    public let firstOpenedAt: Nullable<Date>?
    /// Where the customer is redirected after paying. Null when not supplied.
    public let redirectUrl: Nullable<String>?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: Int? = nil,
        quoteRequestId: Int? = nil,
        platform: GetEmbedSessionsIdResponsePlatform? = nil,
        embedUrl: String? = nil,
        expiresAt: Date? = nil,
        parentOrigin: Nullable<String>? = nil,
        deepLink: Nullable<String>? = nil,
        locale: Nullable<String>? = nil,
        expired: Bool? = nil,
        firstOpenedAt: Nullable<Date>? = nil,
        redirectUrl: Nullable<String>? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.quoteRequestId = quoteRequestId
        self.platform = platform
        self.embedUrl = embedUrl
        self.expiresAt = expiresAt
        self.parentOrigin = parentOrigin
        self.deepLink = deepLink
        self.locale = locale
        self.expired = expired
        self.firstOpenedAt = firstOpenedAt
        self.redirectUrl = redirectUrl
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decodeIfPresent(Int.self, forKey: .id)
        self.quoteRequestId = try container.decodeIfPresent(Int.self, forKey: .quoteRequestId)
        self.platform = try container.decodeIfPresent(GetEmbedSessionsIdResponsePlatform.self, forKey: .platform)
        self.embedUrl = try container.decodeIfPresent(String.self, forKey: .embedUrl)
        self.expiresAt = try container.decodeIfPresent(Date.self, forKey: .expiresAt)
        self.parentOrigin = try container.decodeNullableIfPresent(String.self, forKey: .parentOrigin)
        self.deepLink = try container.decodeNullableIfPresent(String.self, forKey: .deepLink)
        self.locale = try container.decodeNullableIfPresent(String.self, forKey: .locale)
        self.expired = try container.decodeIfPresent(Bool.self, forKey: .expired)
        self.firstOpenedAt = try container.decodeNullableIfPresent(Date.self, forKey: .firstOpenedAt)
        self.redirectUrl = try container.decodeNullableIfPresent(String.self, forKey: .redirectUrl)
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
        try container.encodeNullableIfPresent(self.parentOrigin, forKey: .parentOrigin)
        try container.encodeNullableIfPresent(self.deepLink, forKey: .deepLink)
        try container.encodeNullableIfPresent(self.locale, forKey: .locale)
        try container.encodeIfPresent(self.expired, forKey: .expired)
        try container.encodeNullableIfPresent(self.firstOpenedAt, forKey: .firstOpenedAt)
        try container.encodeNullableIfPresent(self.redirectUrl, forKey: .redirectUrl)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case quoteRequestId = "quote_request_id"
        case platform
        case embedUrl = "embed_url"
        case expiresAt = "expires_at"
        case parentOrigin = "parent_origin"
        case deepLink = "deep_link"
        case locale
        case expired
        case firstOpenedAt = "first_opened_at"
        case redirectUrl = "redirect_url"
    }
}