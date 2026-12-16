import Foundation

public struct PostEmbedSessionsIdPhotosResponse: Codable, Hashable, Sendable {
    /// The session id.
    public let id: Int?
    /// The quote request the photos were stored on.
    public let quoteRequestId: Int?
    /// The stored photo URLs, keyed by position.
    public let attachments: [String: JSONValue]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: Int? = nil,
        quoteRequestId: Int? = nil,
        attachments: [String: JSONValue]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.quoteRequestId = quoteRequestId
        self.attachments = attachments
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decodeIfPresent(Int.self, forKey: .id)
        self.quoteRequestId = try container.decodeIfPresent(Int.self, forKey: .quoteRequestId)
        self.attachments = try container.decodeIfPresent([String: JSONValue].self, forKey: .attachments)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.id, forKey: .id)
        try container.encodeIfPresent(self.quoteRequestId, forKey: .quoteRequestId)
        try container.encodeIfPresent(self.attachments, forKey: .attachments)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case quoteRequestId = "quote_request_id"
        case attachments
    }
}