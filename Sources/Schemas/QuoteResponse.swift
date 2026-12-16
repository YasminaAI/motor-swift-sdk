import Foundation

/// The quote request as stored by Yasmina. It echoes the values you sent — so a stored response is enough to re-render the customer's page later — and adds the top-level `id` and the `quotes` array of provider offers. Policy issuance points back at one exact selection inside this response: the top-level `id`, one `quotes[].quote_reference_id`, one `quotes[].prices[].quote_price_id` from that same quote, and the `quote_benefit_id` of each paid benefit the customer chose.
public struct QuoteResponse: Codable, Hashable, Sendable {
    /// Yasmina's identifier for this quote request. Send it as `quote_request_id` when issuing a policy, and use it with the Show Quote and Delete Quote APIs.
    public let id: Int?
    /// One entry per offer returned by the insurance providers. Empty when no provider priced this vehicle and driver combination.
    public let quotes: [CompanyQuote]?
    /// Your client identifier. The same value on every quote request you create.
    public let clientId: String?
    /// The five vehicle photos once uploaded, keyed by position. `null` until the Upload Vehicle Photos API is called.
    public let attachments: Nullable<QuoteResponseAttachments>?
    /// When the quote request was made. Read it together with `quotes[].quote_expiry_date` when deciding whether to re-quote.
    public let createdAt: Date?
    /// When the record last changed, for example after vehicle photos were uploaded.
    public let updatedAt: Date?
    /// The owner's national ID (starts with 1) or Iqama ID (starts with 2), echoed from the request.
    public let ownerId: String?
    /// The owner's phone number
    public let phone: String?
    /// The owner's birthdate. Hijri for Saudi nationals, Gregorian for others. Null for a company buyer, whose drivers carry their own
    public let birthdate: CalendarDate?
    /// The car sequence number, 5 to 10 digits
    public let carSequenceNumber: Int?
    /// Customs card number for an imported vehicle. Present when custom_number was used in the request.
    public let customNumber: String?
    /// Vehicle maker code used to register a customs-card vehicle.
    public let makerCode: Int?
    /// Vehicle model code used to register a customs-card vehicle.
    public let modelCode: Int?
    /// Vehicle body-type code used to register a customs-card vehicle.
    public let bodyTypeCode: Int?
    /// Whether it was a car transfer or not
    public let isOwnershipTransfer: Bool?
    /// The estimated cost of the car
    public let carEstimatedCost: Double?
    /// The car model year
    public let carModelYear: Int?
    /// Requested policy start date in YYYY-MM-DD. Returned if provided in the quote request.
    public let startDate: CalendarDate?
    /// List of drivers associated with this quote request. Returned if drivers were provided in the request.
    public let drivers: [QuoteResponseDriversItem]?
    /// The owner's email, echoed from the request.
    public let email: String?
    /// The current owner's ID on an ownership transfer. Filled with `owner_id` when `is_ownership_transfer` is false.
    public let currentCarOwnerId: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        id: Int? = nil,
        quotes: [CompanyQuote]? = nil,
        clientId: String? = nil,
        attachments: Nullable<QuoteResponseAttachments>? = nil,
        createdAt: Date? = nil,
        updatedAt: Date? = nil,
        ownerId: String? = nil,
        phone: String? = nil,
        birthdate: CalendarDate? = nil,
        carSequenceNumber: Int? = nil,
        customNumber: String? = nil,
        makerCode: Int? = nil,
        modelCode: Int? = nil,
        bodyTypeCode: Int? = nil,
        isOwnershipTransfer: Bool? = nil,
        carEstimatedCost: Double? = nil,
        carModelYear: Int? = nil,
        startDate: CalendarDate? = nil,
        drivers: [QuoteResponseDriversItem]? = nil,
        email: String? = nil,
        currentCarOwnerId: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.id = id
        self.quotes = quotes
        self.clientId = clientId
        self.attachments = attachments
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.ownerId = ownerId
        self.phone = phone
        self.birthdate = birthdate
        self.carSequenceNumber = carSequenceNumber
        self.customNumber = customNumber
        self.makerCode = makerCode
        self.modelCode = modelCode
        self.bodyTypeCode = bodyTypeCode
        self.isOwnershipTransfer = isOwnershipTransfer
        self.carEstimatedCost = carEstimatedCost
        self.carModelYear = carModelYear
        self.startDate = startDate
        self.drivers = drivers
        self.email = email
        self.currentCarOwnerId = currentCarOwnerId
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decodeIfPresent(Int.self, forKey: .id)
        self.quotes = try container.decodeIfPresent([CompanyQuote].self, forKey: .quotes)
        self.clientId = try container.decodeIfPresent(String.self, forKey: .clientId)
        self.attachments = try container.decodeNullableIfPresent(QuoteResponseAttachments.self, forKey: .attachments)
        self.createdAt = try container.decodeIfPresent(Date.self, forKey: .createdAt)
        self.updatedAt = try container.decodeIfPresent(Date.self, forKey: .updatedAt)
        self.ownerId = try container.decodeIfPresent(String.self, forKey: .ownerId)
        self.phone = try container.decodeIfPresent(String.self, forKey: .phone)
        self.birthdate = try container.decodeIfPresent(CalendarDate.self, forKey: .birthdate)
        self.carSequenceNumber = try container.decodeIfPresent(Int.self, forKey: .carSequenceNumber)
        self.customNumber = try container.decodeIfPresent(String.self, forKey: .customNumber)
        self.makerCode = try container.decodeIfPresent(Int.self, forKey: .makerCode)
        self.modelCode = try container.decodeIfPresent(Int.self, forKey: .modelCode)
        self.bodyTypeCode = try container.decodeIfPresent(Int.self, forKey: .bodyTypeCode)
        self.isOwnershipTransfer = try container.decodeIfPresent(Bool.self, forKey: .isOwnershipTransfer)
        self.carEstimatedCost = try container.decodeIfPresent(Double.self, forKey: .carEstimatedCost)
        self.carModelYear = try container.decodeIfPresent(Int.self, forKey: .carModelYear)
        self.startDate = try container.decodeIfPresent(CalendarDate.self, forKey: .startDate)
        self.drivers = try container.decodeIfPresent([QuoteResponseDriversItem].self, forKey: .drivers)
        self.email = try container.decodeIfPresent(String.self, forKey: .email)
        self.currentCarOwnerId = try container.decodeIfPresent(String.self, forKey: .currentCarOwnerId)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.id, forKey: .id)
        try container.encodeIfPresent(self.quotes, forKey: .quotes)
        try container.encodeIfPresent(self.clientId, forKey: .clientId)
        try container.encodeNullableIfPresent(self.attachments, forKey: .attachments)
        try container.encodeIfPresent(self.createdAt, forKey: .createdAt)
        try container.encodeIfPresent(self.updatedAt, forKey: .updatedAt)
        try container.encodeIfPresent(self.ownerId, forKey: .ownerId)
        try container.encodeIfPresent(self.phone, forKey: .phone)
        try container.encodeIfPresent(self.birthdate, forKey: .birthdate)
        try container.encodeIfPresent(self.carSequenceNumber, forKey: .carSequenceNumber)
        try container.encodeIfPresent(self.customNumber, forKey: .customNumber)
        try container.encodeIfPresent(self.makerCode, forKey: .makerCode)
        try container.encodeIfPresent(self.modelCode, forKey: .modelCode)
        try container.encodeIfPresent(self.bodyTypeCode, forKey: .bodyTypeCode)
        try container.encodeIfPresent(self.isOwnershipTransfer, forKey: .isOwnershipTransfer)
        try container.encodeIfPresent(self.carEstimatedCost, forKey: .carEstimatedCost)
        try container.encodeIfPresent(self.carModelYear, forKey: .carModelYear)
        try container.encodeIfPresent(self.startDate, forKey: .startDate)
        try container.encodeIfPresent(self.drivers, forKey: .drivers)
        try container.encodeIfPresent(self.email, forKey: .email)
        try container.encodeIfPresent(self.currentCarOwnerId, forKey: .currentCarOwnerId)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case id
        case quotes
        case clientId = "client_id"
        case attachments
        case createdAt = "created_at"
        case updatedAt = "updated_at"
        case ownerId = "owner_id"
        case phone
        case birthdate
        case carSequenceNumber = "car_sequence_number"
        case customNumber = "custom_number"
        case makerCode = "maker_code"
        case modelCode = "model_code"
        case bodyTypeCode = "body_type_code"
        case isOwnershipTransfer = "is_ownership_transfer"
        case carEstimatedCost = "car_estimated_cost"
        case carModelYear = "car_model_year"
        case startDate = "start_date"
        case drivers
        case email
        case currentCarOwnerId = "current_car_owner_id"
    }
}