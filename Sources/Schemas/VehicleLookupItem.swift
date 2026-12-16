import Foundation

public struct VehicleLookupItem: Codable, Hashable, Sendable {
    /// Provider-compatible vehicle lookup code.
    public let code: Int
    /// English display name.
    public let nameEn: Nullable<String>
    /// Arabic display name.
    public let nameAr: Nullable<String>
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        code: Int,
        nameEn: Nullable<String>,
        nameAr: Nullable<String>,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.code = code
        self.nameEn = nameEn
        self.nameAr = nameAr
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.code = try container.decode(Int.self, forKey: .code)
        self.nameEn = try container.decode(Nullable<String>.self, forKey: .nameEn)
        self.nameAr = try container.decode(Nullable<String>.self, forKey: .nameAr)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.code, forKey: .code)
        try container.encode(self.nameEn, forKey: .nameEn)
        try container.encode(self.nameAr, forKey: .nameAr)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case code
        case nameEn = "name_en"
        case nameAr = "name_ar"
    }
}