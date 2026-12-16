import Foundation

/// One offer from one insurance provider. The same company can appear several times in `quotes`: each entry is a distinct combination of cover type (`type`) and repair type (`fix_type`), with its own reference, prices and benefits. Group by `company_name` if you want one card per company.
public struct CompanyQuote: Codable, Hashable, Sendable {
    /// The provider's identifier for this offer. Send it as `quote_reference_id` to the Issue Policy OTP API and the Issue Policy API. It is unique per offer, not per company.
    public let quoteReferenceId: String?
    /// English name of the insurance company.
    public let companyName: String?
    /// Arabic name of the insurance company. Use this field instead of `company_name` when rendering Arabic UIs. Falls back to the English name for companies that are not yet mapped.
    public let companyNameAr: String?
    /// Absolute CDN URL of the company's wide logo, for quote cards. Empty string when no logo is on file. The CDN host differs between sandbox and production — render the URL as returned rather than rebuilding it.
    public let companyLogoUrl: String?
    /// Absolute CDN URL of the company's square logo, for avatars and list rows. Empty string when none is on file.
    public let squareCompanyLogoUrl: String?
    /// Deprecated. A path relative to Yasmina's own web app rather than a usable URL. Kept for backward compatibility — use `company_logo_url`.
    public let companyLogo: String?
    /// Normalised cover category, and the field to filter and group on. `Comprehensive` covers the customer's own vehicle as well as third parties, `TPL` is third-party liability only, and `TPL +` covers every enhanced third-party product regardless of what the provider calls it.
    public let type: CompanyQuoteType?
    /// The provider's own wording for the product, unnormalised (e.g. "TPL Plus", "TPL + OD", "Wafi Smart"). Show this to the customer; filter on `type`.
    public let insuranceTypeDisplay: String?
    /// Arabic translation of `insurance_type_display`. Use this field for Arabic UIs. Falls back to the English value for provider-specific products that do not have a translation.
    public let insuranceTypeDisplayAr: String?
    /// Where a claim is repaired: `Agency` (the manufacturer's authorised dealer, more expensive) or `workshop` (an approved independent garage). Empty on TPL quotes, which carry no own-damage repair. This is the usual reason two quotes from the same company differ in price.
    public let fixType: String?
    /// The vehicle value this quote was priced against, in SAR — the provider's own valuation, falling back to the `car_estimated_cost` you sent when the provider does not return one. On Comprehensive quotes it is the ceiling of an own-damage payout.
    public let vehicleEstimatedValue: Double?
    /// When the provider's offer lapses. Validity varies by provider and product, from days to months. After this moment the offer can no longer be issued — request fresh quotes instead of replaying a stored response.
    public let quoteExpiryDate: Date?
    /// The price options for this quote, one per deductible.
    public let prices: [QuotePrice]?
    /// The benefits attached to this quote, both the ones included in the cover (`amount` = 0) and the optional paid extras (`amount` > 0).
    public let benefits: [Benefit]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        quoteReferenceId: String? = nil,
        companyName: String? = nil,
        companyNameAr: String? = nil,
        companyLogoUrl: String? = nil,
        squareCompanyLogoUrl: String? = nil,
        companyLogo: String? = nil,
        type: CompanyQuoteType? = nil,
        insuranceTypeDisplay: String? = nil,
        insuranceTypeDisplayAr: String? = nil,
        fixType: String? = nil,
        vehicleEstimatedValue: Double? = nil,
        quoteExpiryDate: Date? = nil,
        prices: [QuotePrice]? = nil,
        benefits: [Benefit]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.quoteReferenceId = quoteReferenceId
        self.companyName = companyName
        self.companyNameAr = companyNameAr
        self.companyLogoUrl = companyLogoUrl
        self.squareCompanyLogoUrl = squareCompanyLogoUrl
        self.companyLogo = companyLogo
        self.type = type
        self.insuranceTypeDisplay = insuranceTypeDisplay
        self.insuranceTypeDisplayAr = insuranceTypeDisplayAr
        self.fixType = fixType
        self.vehicleEstimatedValue = vehicleEstimatedValue
        self.quoteExpiryDate = quoteExpiryDate
        self.prices = prices
        self.benefits = benefits
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.quoteReferenceId = try container.decodeIfPresent(String.self, forKey: .quoteReferenceId)
        self.companyName = try container.decodeIfPresent(String.self, forKey: .companyName)
        self.companyNameAr = try container.decodeIfPresent(String.self, forKey: .companyNameAr)
        self.companyLogoUrl = try container.decodeIfPresent(String.self, forKey: .companyLogoUrl)
        self.squareCompanyLogoUrl = try container.decodeIfPresent(String.self, forKey: .squareCompanyLogoUrl)
        self.companyLogo = try container.decodeIfPresent(String.self, forKey: .companyLogo)
        self.type = try container.decodeIfPresent(CompanyQuoteType.self, forKey: .type)
        self.insuranceTypeDisplay = try container.decodeIfPresent(String.self, forKey: .insuranceTypeDisplay)
        self.insuranceTypeDisplayAr = try container.decodeIfPresent(String.self, forKey: .insuranceTypeDisplayAr)
        self.fixType = try container.decodeIfPresent(String.self, forKey: .fixType)
        self.vehicleEstimatedValue = try container.decodeIfPresent(Double.self, forKey: .vehicleEstimatedValue)
        self.quoteExpiryDate = try container.decodeIfPresent(Date.self, forKey: .quoteExpiryDate)
        self.prices = try container.decodeIfPresent([QuotePrice].self, forKey: .prices)
        self.benefits = try container.decodeIfPresent([Benefit].self, forKey: .benefits)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.quoteReferenceId, forKey: .quoteReferenceId)
        try container.encodeIfPresent(self.companyName, forKey: .companyName)
        try container.encodeIfPresent(self.companyNameAr, forKey: .companyNameAr)
        try container.encodeIfPresent(self.companyLogoUrl, forKey: .companyLogoUrl)
        try container.encodeIfPresent(self.squareCompanyLogoUrl, forKey: .squareCompanyLogoUrl)
        try container.encodeIfPresent(self.companyLogo, forKey: .companyLogo)
        try container.encodeIfPresent(self.type, forKey: .type)
        try container.encodeIfPresent(self.insuranceTypeDisplay, forKey: .insuranceTypeDisplay)
        try container.encodeIfPresent(self.insuranceTypeDisplayAr, forKey: .insuranceTypeDisplayAr)
        try container.encodeIfPresent(self.fixType, forKey: .fixType)
        try container.encodeIfPresent(self.vehicleEstimatedValue, forKey: .vehicleEstimatedValue)
        try container.encodeIfPresent(self.quoteExpiryDate, forKey: .quoteExpiryDate)
        try container.encodeIfPresent(self.prices, forKey: .prices)
        try container.encodeIfPresent(self.benefits, forKey: .benefits)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case quoteReferenceId = "quote_reference_id"
        case companyName = "company_name"
        case companyNameAr = "company_name_ar"
        case companyLogoUrl = "company_logo_url"
        case squareCompanyLogoUrl = "square_company_logo_url"
        case companyLogo = "company_logo"
        case type
        case insuranceTypeDisplay = "insurance_type_display"
        case insuranceTypeDisplayAr = "insurance_type_display_ar"
        case fixType = "fix_type"
        case vehicleEstimatedValue = "vehicle_estimated_value"
        case quoteExpiryDate = "quote_expiry_date"
        case prices
        case benefits
    }
}