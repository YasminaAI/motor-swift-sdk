import Foundation

/// The details the policy was issued on.
public struct PolicyMetaData: Codable, Hashable, Sendable {
    /// Comprehensive or TPL.
    public let insuranceType: String?
    /// The insurer behind the policy.
    public let insuranceCompany: String?
    /// The quote request this policy came from. Use it to tie the policy back to your own record.
    public let quoteRequestId: Int?
    /// The quote the customer chose.
    public let quoteReferenceId: String?
    /// The priced option the customer chose.
    public let quotePriceId: String?
    /// When that price stopped being valid.
    public let quoteExpiryDate: Date?
    /// First day of cover, as sent when the policy was issued.
    public let policyStartDate: CalendarDate?
    /// National or Iqama id of the person insured.
    public let newOwnerId: String?
    /// Set when the vehicle is being transferred.
    public let previousOwnerId: Nullable<String>?
    /// The vehicle, when identified by sequence number.
    public let carSequenceNumber: Nullable<Int>?
    /// The vehicle, when identified by customs card number.
    public let customNumber: Nullable<String>?
    /// The customer's payout account. Refunds are transferred to it; it is never charged.
    public let iban: String?
    /// The optional add-ons the customer chose.
    public let benefits: [String]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        insuranceType: String? = nil,
        insuranceCompany: String? = nil,
        quoteRequestId: Int? = nil,
        quoteReferenceId: String? = nil,
        quotePriceId: String? = nil,
        quoteExpiryDate: Date? = nil,
        policyStartDate: CalendarDate? = nil,
        newOwnerId: String? = nil,
        previousOwnerId: Nullable<String>? = nil,
        carSequenceNumber: Nullable<Int>? = nil,
        customNumber: Nullable<String>? = nil,
        iban: String? = nil,
        benefits: [String]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.insuranceType = insuranceType
        self.insuranceCompany = insuranceCompany
        self.quoteRequestId = quoteRequestId
        self.quoteReferenceId = quoteReferenceId
        self.quotePriceId = quotePriceId
        self.quoteExpiryDate = quoteExpiryDate
        self.policyStartDate = policyStartDate
        self.newOwnerId = newOwnerId
        self.previousOwnerId = previousOwnerId
        self.carSequenceNumber = carSequenceNumber
        self.customNumber = customNumber
        self.iban = iban
        self.benefits = benefits
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.insuranceType = try container.decodeIfPresent(String.self, forKey: .insuranceType)
        self.insuranceCompany = try container.decodeIfPresent(String.self, forKey: .insuranceCompany)
        self.quoteRequestId = try container.decodeIfPresent(Int.self, forKey: .quoteRequestId)
        self.quoteReferenceId = try container.decodeIfPresent(String.self, forKey: .quoteReferenceId)
        self.quotePriceId = try container.decodeIfPresent(String.self, forKey: .quotePriceId)
        self.quoteExpiryDate = try container.decodeIfPresent(Date.self, forKey: .quoteExpiryDate)
        self.policyStartDate = try container.decodeIfPresent(CalendarDate.self, forKey: .policyStartDate)
        self.newOwnerId = try container.decodeIfPresent(String.self, forKey: .newOwnerId)
        self.previousOwnerId = try container.decodeNullableIfPresent(String.self, forKey: .previousOwnerId)
        self.carSequenceNumber = try container.decodeNullableIfPresent(Int.self, forKey: .carSequenceNumber)
        self.customNumber = try container.decodeNullableIfPresent(String.self, forKey: .customNumber)
        self.iban = try container.decodeIfPresent(String.self, forKey: .iban)
        self.benefits = try container.decodeIfPresent([String].self, forKey: .benefits)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.insuranceType, forKey: .insuranceType)
        try container.encodeIfPresent(self.insuranceCompany, forKey: .insuranceCompany)
        try container.encodeIfPresent(self.quoteRequestId, forKey: .quoteRequestId)
        try container.encodeIfPresent(self.quoteReferenceId, forKey: .quoteReferenceId)
        try container.encodeIfPresent(self.quotePriceId, forKey: .quotePriceId)
        try container.encodeIfPresent(self.quoteExpiryDate, forKey: .quoteExpiryDate)
        try container.encodeIfPresent(self.policyStartDate, forKey: .policyStartDate)
        try container.encodeIfPresent(self.newOwnerId, forKey: .newOwnerId)
        try container.encodeNullableIfPresent(self.previousOwnerId, forKey: .previousOwnerId)
        try container.encodeNullableIfPresent(self.carSequenceNumber, forKey: .carSequenceNumber)
        try container.encodeNullableIfPresent(self.customNumber, forKey: .customNumber)
        try container.encodeIfPresent(self.iban, forKey: .iban)
        try container.encodeIfPresent(self.benefits, forKey: .benefits)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case insuranceType = "insurance_type"
        case insuranceCompany = "insurance_company"
        case quoteRequestId = "quote_request_id"
        case quoteReferenceId = "quote_reference_id"
        case quotePriceId = "quote_price_id"
        case quoteExpiryDate = "quote_expiry_date"
        case policyStartDate = "policy_start_date"
        case newOwnerId = "new_owner_id"
        case previousOwnerId = "previous_owner_id"
        case carSequenceNumber = "car_sequence_number"
        case customNumber = "custom_number"
        case iban
        case benefits
    }
}