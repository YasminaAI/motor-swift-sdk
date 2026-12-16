import Foundation

/// The five vehicle photos once uploaded, keyed by position. `null` until the Upload Vehicle Photos API is called.
public struct QuoteResponseAttachments: Codable, Hashable, Sendable {
    public let front: String?
    public let back: String?
    public let right: String?
    public let left: String?
    public let chassis: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        front: String? = nil,
        back: String? = nil,
        right: String? = nil,
        left: String? = nil,
        chassis: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.front = front
        self.back = back
        self.right = right
        self.left = left
        self.chassis = chassis
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.front = try container.decodeIfPresent(String.self, forKey: .front)
        self.back = try container.decodeIfPresent(String.self, forKey: .back)
        self.right = try container.decodeIfPresent(String.self, forKey: .right)
        self.left = try container.decodeIfPresent(String.self, forKey: .left)
        self.chassis = try container.decodeIfPresent(String.self, forKey: .chassis)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.front, forKey: .front)
        try container.encodeIfPresent(self.back, forKey: .back)
        try container.encodeIfPresent(self.right, forKey: .right)
        try container.encodeIfPresent(self.left, forKey: .left)
        try container.encodeIfPresent(self.chassis, forKey: .chassis)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case front
        case back
        case right
        case left
        case chassis
    }
}