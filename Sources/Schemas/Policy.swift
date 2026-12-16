import Foundation

/// A motor policy. The same object is returned by Issue policy and Show policy, and is what the webhooks carry.
public struct Policy: Codable, Hashable, Sendable {
    /// The Yasmina policy id. Quote it in support requests.
    public let id: Int?
    /// 0 awaiting payment, 1 issued, 2 cancelled. It becomes 1 once payment has cleared and the insurer has issued the policy.
    public let status: Int?
    /// What the customer paid, in SAR, including VAT.
    public let price: Double?
    /// Always 6 for comprehensive motor.
    public let productId: Int?
    /// The insurer's own policy number, set when the policy is issued. Treat it as free text: insurers use their own formats, and many are not numeric.
    public let providerPolicyId: Nullable<String>?
    /// Storage key of the policy document. Use policy_url to download it.
    public let providerPolicy: Nullable<String>?
    /// Link to the policy document. Download the file rather than storing the link, and do not hardcode the host.
    public let policyUrl: Nullable<String>?
    /// Link to the invoice, on the same terms as policy_url.
    public let invoiceUrl: Nullable<String>?
    /// Where the customer pays. Already used by the time the policy is issued.
    public let paymentLink: Nullable<String>?
    /// Where the customer is sent after paying, if you supplied one.
    public let redirectUrl: Nullable<String>?
    /// First day of cover.
    public let startDate: CalendarDate?
    /// Last day of cover.
    public let expirationDate: CalendarDate?
    /// When the policy was created, before payment.
    public let createdAt: Date?
    /// When payment cleared. Null until the customer has paid.
    public let purchasedAt: Nullable<Date>?
    /// When the policy document was attached. For issued policies this is the closest available issue timestamp.
    public let uploadedAt: Nullable<Date>?
    /// The details the policy was issued on.
    public let metaData: PolicyMetaData?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: Int? = nil,
        status: Int? = nil,
        price: Double? = nil,
        productId: Int? = nil,
        providerPolicyId: Nullable<String>? = nil,
        providerPolicy: Nullable<String>? = nil,
        policyUrl: Nullable<String>? = nil,
        invoiceUrl: Nullable<String>? = nil,
        paymentLink: Nullable<String>? = nil,
        redirectUrl: Nullable<String>? = nil,
        startDate: CalendarDate? = nil,
        expirationDate: CalendarDate? = nil,
        createdAt: Date? = nil,
        purchasedAt: Nullable<Date>? = nil,
        uploadedAt: Nullable<Date>? = nil,
        metaData: PolicyMetaData? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.status = status
        self.price = price
        self.productId = productId
        self.providerPolicyId = providerPolicyId
        self.providerPolicy = providerPolicy
        self.policyUrl = policyUrl
        self.invoiceUrl = invoiceUrl
        self.paymentLink = paymentLink
        self.redirectUrl = redirectUrl
        self.startDate = startDate
        self.expirationDate = expirationDate
        self.createdAt = createdAt
        self.purchasedAt = purchasedAt
        self.uploadedAt = uploadedAt
        self.metaData = metaData
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decodeIfPresent(Int.self, forKey: .id)
        self.status = try container.decodeIfPresent(Int.self, forKey: .status)
        self.price = try container.decodeIfPresent(Double.self, forKey: .price)
        self.productId = try container.decodeIfPresent(Int.self, forKey: .productId)
        self.providerPolicyId = try container.decodeNullableIfPresent(String.self, forKey: .providerPolicyId)
        self.providerPolicy = try container.decodeNullableIfPresent(String.self, forKey: .providerPolicy)
        self.policyUrl = try container.decodeNullableIfPresent(String.self, forKey: .policyUrl)
        self.invoiceUrl = try container.decodeNullableIfPresent(String.self, forKey: .invoiceUrl)
        self.paymentLink = try container.decodeNullableIfPresent(String.self, forKey: .paymentLink)
        self.redirectUrl = try container.decodeNullableIfPresent(String.self, forKey: .redirectUrl)
        self.startDate = try container.decodeIfPresent(CalendarDate.self, forKey: .startDate)
        self.expirationDate = try container.decodeIfPresent(CalendarDate.self, forKey: .expirationDate)
        self.createdAt = try container.decodeIfPresent(Date.self, forKey: .createdAt)
        self.purchasedAt = try container.decodeNullableIfPresent(Date.self, forKey: .purchasedAt)
        self.uploadedAt = try container.decodeNullableIfPresent(Date.self, forKey: .uploadedAt)
        self.metaData = try container.decodeIfPresent(PolicyMetaData.self, forKey: .metaData)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.id, forKey: .id)
        try container.encodeIfPresent(self.status, forKey: .status)
        try container.encodeIfPresent(self.price, forKey: .price)
        try container.encodeIfPresent(self.productId, forKey: .productId)
        try container.encodeNullableIfPresent(self.providerPolicyId, forKey: .providerPolicyId)
        try container.encodeNullableIfPresent(self.providerPolicy, forKey: .providerPolicy)
        try container.encodeNullableIfPresent(self.policyUrl, forKey: .policyUrl)
        try container.encodeNullableIfPresent(self.invoiceUrl, forKey: .invoiceUrl)
        try container.encodeNullableIfPresent(self.paymentLink, forKey: .paymentLink)
        try container.encodeNullableIfPresent(self.redirectUrl, forKey: .redirectUrl)
        try container.encodeIfPresent(self.startDate, forKey: .startDate)
        try container.encodeIfPresent(self.expirationDate, forKey: .expirationDate)
        try container.encodeIfPresent(self.createdAt, forKey: .createdAt)
        try container.encodeNullableIfPresent(self.purchasedAt, forKey: .purchasedAt)
        try container.encodeNullableIfPresent(self.uploadedAt, forKey: .uploadedAt)
        try container.encodeIfPresent(self.metaData, forKey: .metaData)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case status
        case price
        case productId = "product_id"
        case providerPolicyId = "provider_policy_id"
        case providerPolicy = "provider_policy"
        case policyUrl = "policy_url"
        case invoiceUrl = "invoice_url"
        case paymentLink = "payment_link"
        case redirectUrl = "redirect_url"
        case startDate = "start_date"
        case expirationDate = "expiration_date"
        case createdAt = "created_at"
        case purchasedAt = "purchased_at"
        case uploadedAt = "uploaded_at"
        case metaData = "meta_data"
    }
}