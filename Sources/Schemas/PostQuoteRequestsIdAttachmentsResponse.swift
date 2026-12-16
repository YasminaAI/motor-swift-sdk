import Foundation

public struct PostQuoteRequestsIdAttachmentsResponse: Codable, Hashable, Sendable {
    /// The stored photo URLs, keyed by position.
    public let attachments: [String: JSONValue]?
    /// True when the provider already held photos for this vehicle from an earlier upload and kept them. Nothing to act on — the quote is ready for the payment OTP either way.
    public let alreadyRegistered: Bool?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        attachments: [String: JSONValue]? = nil,
        alreadyRegistered: Bool? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.attachments = attachments
        self.alreadyRegistered = alreadyRegistered
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.attachments = try container.decodeIfPresent([String: JSONValue].self, forKey: .attachments)
        self.alreadyRegistered = try container.decodeIfPresent(Bool.self, forKey: .alreadyRegistered)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.attachments, forKey: .attachments)
        try container.encodeIfPresent(self.alreadyRegistered, forKey: .alreadyRegistered)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case attachments
        case alreadyRegistered = "already_registered"
    }
}