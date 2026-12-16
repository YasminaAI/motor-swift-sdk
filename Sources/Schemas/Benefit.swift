import Foundation

/// An add-on attached to a provider quote. `amount` tells the two kinds apart: `0` means the benefit is already included in the cover at no extra cost and must not be sent when issuing; a value greater than `0` means it is optional and is only added if you send its `quote_benefit_id` in the `benefits` array of the Issue Policy API.
public struct Benefit: Codable, Hashable, Sendable {
    /// Identifies this benefit on this quote. Send the IDs of the paid benefits the customer selected as the `benefits` array when issuing. The same benefit on another provider's quote has a different ID.
    public let quoteBenefitId: String?
    /// The provider's benefit code. Stable across quote requests, so it is the right key for mapping benefits to your own copy and icons, or for remembering a customer's preferences.
    public let id: String?
    /// English name of the benefit.
    public let name: String?
    /// Arabic name of the benefit. Use this field instead of `name` when rendering Arabic UIs.
    public let nameAr: String?
    /// Price of the benefit in SAR, excluding VAT. `0` means the benefit is included with the cover at no extra cost.
    public let amount: Double?
    /// VAT on `amount`, in SAR. `0` for included benefits.
    public let vat: Double?
    /// Provider link to the benefit's terms, when one is supplied. Usually `null`.
    public let url: Nullable<String>?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        quoteBenefitId: String? = nil,
        id: String? = nil,
        name: String? = nil,
        nameAr: String? = nil,
        amount: Double? = nil,
        vat: Double? = nil,
        url: Nullable<String>? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.quoteBenefitId = quoteBenefitId
        self.id = id
        self.name = name
        self.nameAr = nameAr
        self.amount = amount
        self.vat = vat
        self.url = url
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.quoteBenefitId = try container.decodeIfPresent(String.self, forKey: .quoteBenefitId)
        self.id = try container.decodeIfPresent(String.self, forKey: .id)
        self.name = try container.decodeIfPresent(String.self, forKey: .name)
        self.nameAr = try container.decodeIfPresent(String.self, forKey: .nameAr)
        self.amount = try container.decodeIfPresent(Double.self, forKey: .amount)
        self.vat = try container.decodeIfPresent(Double.self, forKey: .vat)
        self.url = try container.decodeNullableIfPresent(String.self, forKey: .url)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.quoteBenefitId, forKey: .quoteBenefitId)
        try container.encodeIfPresent(self.id, forKey: .id)
        try container.encodeIfPresent(self.name, forKey: .name)
        try container.encodeIfPresent(self.nameAr, forKey: .nameAr)
        try container.encodeIfPresent(self.amount, forKey: .amount)
        try container.encodeIfPresent(self.vat, forKey: .vat)
        try container.encodeNullableIfPresent(self.url, forKey: .url)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case quoteBenefitId = "quote_benefit_id"
        case id
        case name
        case nameAr = "name_ar"
        case amount
        case vat
        case url
    }
}