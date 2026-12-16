import Foundation

/// One price option inside a provider quote. A quote carries several of these — the same cover at different deductibles — so a higher deductible buys a lower premium. Comprehensive quotes commonly return ten or more options; TPL quotes usually return one.
public struct QuotePrice: Codable, Hashable, Sendable {
    /// Identifies the price the customer selected. Send it as `quote_price_id` to the Issue Policy OTP API, the Issue Policy API and the Upload Vehicle Photos API. It belongs to one quote only — it must be sent with the `quote_reference_id` of the quote it came from.
    public let quotePriceId: String?
    /// The excess in SAR that the customer pays out of pocket on each claim. `null` on TPL quotes, which have no deductible.
    public let deductible: Nullable<Double>?
    /// Premium for this option in SAR, before VAT.
    public let subtotal: Double?
    /// VAT rate applied to the premium, as a percentage.
    public let vatPercentage: Double?
    /// VAT amount in SAR for this option.
    public let vat: Double?
    /// `subtotal` + `vat`: what the customer pays for the cover itself. It does not include optional benefits — each paid benefit adds its own `amount` and `vat` on top.
    public let total: Double?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        quotePriceId: String? = nil,
        deductible: Nullable<Double>? = nil,
        subtotal: Double? = nil,
        vatPercentage: Double? = nil,
        vat: Double? = nil,
        total: Double? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.quotePriceId = quotePriceId
        self.deductible = deductible
        self.subtotal = subtotal
        self.vatPercentage = vatPercentage
        self.vat = vat
        self.total = total
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.quotePriceId = try container.decodeIfPresent(String.self, forKey: .quotePriceId)
        self.deductible = try container.decodeNullableIfPresent(Double.self, forKey: .deductible)
        self.subtotal = try container.decodeIfPresent(Double.self, forKey: .subtotal)
        self.vatPercentage = try container.decodeIfPresent(Double.self, forKey: .vatPercentage)
        self.vat = try container.decodeIfPresent(Double.self, forKey: .vat)
        self.total = try container.decodeIfPresent(Double.self, forKey: .total)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.quotePriceId, forKey: .quotePriceId)
        try container.encodeNullableIfPresent(self.deductible, forKey: .deductible)
        try container.encodeIfPresent(self.subtotal, forKey: .subtotal)
        try container.encodeIfPresent(self.vatPercentage, forKey: .vatPercentage)
        try container.encodeIfPresent(self.vat, forKey: .vat)
        try container.encodeIfPresent(self.total, forKey: .total)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case quotePriceId = "quote_price_id"
        case deductible
        case subtotal
        case vatPercentage = "vat_percentage"
        case vat
        case total
    }
}