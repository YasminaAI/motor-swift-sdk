import Foundation

extension Requests {
    public struct PostEmbedSessionsRequest: Codable, Hashable, Sendable {
        /// The OTP received by the customer from the Request OTP API
        public let otp: String
        /// The buyer's ID, 10 digits. For a person: a national ID (starts with 1 for Saudi nationals) or an Iqama ID (starts with 2 for residents). For a company (SME Motor): its Commercial Registration number (starts with 7), together with authorized_person_id and drivers.
        public let ownerId: String
        /// Company buyer only (owner_id starts with 7), and required then: the national ID or Iqama ID of the person authorized to act for the company, who verifies by OTP and signs. Not accepted for an individual buyer.
        public let authorizedPersonId: String?
        /// Email address must be valid and belongs to the customer
        public let email: String
        /// Phone number must start with 05 and be 10 digits
        public let phone: String
        /// Individual buyer only, and required then: the owner's birthdate in YYYY-MM-DD format. For a Saudi national ID (starts with 1) give the Hijri (Umm al-Qura) date printed on the ID, for example 1409-09-14; for an Iqama ID (starts with 2) give a Gregorian date. The owner must be between 18 and 110 years old. A company buyer (owner_id starts with 7) has no birthdate: each of its drivers carries their own, and one sent for a company is ignored.
        public let birthdate: CalendarDate?
        /// Car sequence number must be 5 to 10 digits
        public let carSequenceNumber: String?
        /// Customs card number between 100000 and 9999999999 for an imported vehicle. When provided, maker_code, model_code, and body_type_code are required, and car_sequence_number must be omitted.
        public let customNumber: String?
        /// Required with custom_number. Use a code returned by GET /vehicle-makers.
        public let makerCode: Int?
        /// Required with custom_number. Use a code returned by GET /vehicle-models for the selected maker_code.
        public let modelCode: Int?
        /// Required with custom_number. Use a code returned by GET /vehicle-body-types.
        public let bodyTypeCode: Int?
        /// Indicates if the ownership is being transferred
        public let isOwnershipTransfer: Bool?
        /// Required if is_ownership_transfer is true; the current owner's national ID (starts with 1) or Iqama ID (starts with 2). Must be exactly 10 digits.
        public let currentCarOwnerId: String?
        /// Estimated cost of the car
        public let carEstimatedCost: Double
        /// Car model year between 1950 and next year
        public let carModelYear: Int?
        /// Desired policy start date in YYYY-MM-DD. Must be between tomorrow and 28 days from today (inclusive). The platform validates this range server-side.
        public let startDate: CalendarDate?
        /// List of drivers for the vehicle, up to four. Optional for an individual buyer: when provided, the owner must be among the drivers with at least 25%; when omitted, the owner is the sole driver at 100%. Required for a company buyer (owner_id starts with 7), with at least one driver: a company cannot drive, and its authorized person is not assumed to drive, so list exactly who does. In both cases the driving_percentage values must add up to 100.
        public let drivers: [PostEmbedSessionsRequestDriversItem]?
        /// Where the session will run. `web` for an iframe, `webview` for a mobile app. There is no default: each one requires a different field below.
        public let platform: PostEmbedSessionsRequestPlatform
        /// Web only, and required there. The site the iframe will sit on: scheme and domain with nothing after it. Must be one of the iframe hosts registered in API Management. Prohibited for a webview, which has no origin.
        public let parentOrigin: String?
        /// WebView only, and required there. Where your app is reopened once the policy is issued, with `?yasmina_policy_id=` added. Must be one of the deep links registered in API Management. Prohibited for the web, which is handed the policy by postMessage instead.
        public let deepLink: String?
        /// Optional. Where the customer gets redirected once a successful purchase is made. Include policyID in a query string and it is replaced with the policy's id. Must be on one of your iframe hosts, or one of your deep links for a WebView. Left out, the customer is redirected to the Yasmina confirmation page.
        public let redirectUrl: String?
        /// The language the embed opens in. Defaults to the customer's browser.
        public let locale: PostEmbedSessionsRequestLocale?
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            otp: String,
            ownerId: String,
            authorizedPersonId: String? = nil,
            email: String,
            phone: String,
            birthdate: CalendarDate? = nil,
            carSequenceNumber: String? = nil,
            customNumber: String? = nil,
            makerCode: Int? = nil,
            modelCode: Int? = nil,
            bodyTypeCode: Int? = nil,
            isOwnershipTransfer: Bool? = nil,
            currentCarOwnerId: String? = nil,
            carEstimatedCost: Double,
            carModelYear: Int? = nil,
            startDate: CalendarDate? = nil,
            drivers: [PostEmbedSessionsRequestDriversItem]? = nil,
            platform: PostEmbedSessionsRequestPlatform,
            parentOrigin: String? = nil,
            deepLink: String? = nil,
            redirectUrl: String? = nil,
            locale: PostEmbedSessionsRequestLocale? = nil,
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.otp = otp
            self.ownerId = ownerId
            self.authorizedPersonId = authorizedPersonId
            self.email = email
            self.phone = phone
            self.birthdate = birthdate
            self.carSequenceNumber = carSequenceNumber
            self.customNumber = customNumber
            self.makerCode = makerCode
            self.modelCode = modelCode
            self.bodyTypeCode = bodyTypeCode
            self.isOwnershipTransfer = isOwnershipTransfer
            self.currentCarOwnerId = currentCarOwnerId
            self.carEstimatedCost = carEstimatedCost
            self.carModelYear = carModelYear
            self.startDate = startDate
            self.drivers = drivers
            self.platform = platform
            self.parentOrigin = parentOrigin
            self.deepLink = deepLink
            self.redirectUrl = redirectUrl
            self.locale = locale
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.otp = try container.decode(String.self, forKey: .otp)
            self.ownerId = try container.decode(String.self, forKey: .ownerId)
            self.authorizedPersonId = try container.decodeIfPresent(String.self, forKey: .authorizedPersonId)
            self.email = try container.decode(String.self, forKey: .email)
            self.phone = try container.decode(String.self, forKey: .phone)
            self.birthdate = try container.decodeIfPresent(CalendarDate.self, forKey: .birthdate)
            self.carSequenceNumber = try container.decodeIfPresent(String.self, forKey: .carSequenceNumber)
            self.customNumber = try container.decodeIfPresent(String.self, forKey: .customNumber)
            self.makerCode = try container.decodeIfPresent(Int.self, forKey: .makerCode)
            self.modelCode = try container.decodeIfPresent(Int.self, forKey: .modelCode)
            self.bodyTypeCode = try container.decodeIfPresent(Int.self, forKey: .bodyTypeCode)
            self.isOwnershipTransfer = try container.decodeIfPresent(Bool.self, forKey: .isOwnershipTransfer)
            self.currentCarOwnerId = try container.decodeIfPresent(String.self, forKey: .currentCarOwnerId)
            self.carEstimatedCost = try container.decode(Double.self, forKey: .carEstimatedCost)
            self.carModelYear = try container.decodeIfPresent(Int.self, forKey: .carModelYear)
            self.startDate = try container.decodeIfPresent(CalendarDate.self, forKey: .startDate)
            self.drivers = try container.decodeIfPresent([PostEmbedSessionsRequestDriversItem].self, forKey: .drivers)
            self.platform = try container.decode(PostEmbedSessionsRequestPlatform.self, forKey: .platform)
            self.parentOrigin = try container.decodeIfPresent(String.self, forKey: .parentOrigin)
            self.deepLink = try container.decodeIfPresent(String.self, forKey: .deepLink)
            self.redirectUrl = try container.decodeIfPresent(String.self, forKey: .redirectUrl)
            self.locale = try container.decodeIfPresent(PostEmbedSessionsRequestLocale.self, forKey: .locale)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.otp, forKey: .otp)
            try container.encode(self.ownerId, forKey: .ownerId)
            try container.encodeIfPresent(self.authorizedPersonId, forKey: .authorizedPersonId)
            try container.encode(self.email, forKey: .email)
            try container.encode(self.phone, forKey: .phone)
            try container.encodeIfPresent(self.birthdate, forKey: .birthdate)
            try container.encodeIfPresent(self.carSequenceNumber, forKey: .carSequenceNumber)
            try container.encodeIfPresent(self.customNumber, forKey: .customNumber)
            try container.encodeIfPresent(self.makerCode, forKey: .makerCode)
            try container.encodeIfPresent(self.modelCode, forKey: .modelCode)
            try container.encodeIfPresent(self.bodyTypeCode, forKey: .bodyTypeCode)
            try container.encodeIfPresent(self.isOwnershipTransfer, forKey: .isOwnershipTransfer)
            try container.encodeIfPresent(self.currentCarOwnerId, forKey: .currentCarOwnerId)
            try container.encode(self.carEstimatedCost, forKey: .carEstimatedCost)
            try container.encodeIfPresent(self.carModelYear, forKey: .carModelYear)
            try container.encodeIfPresent(self.startDate, forKey: .startDate)
            try container.encodeIfPresent(self.drivers, forKey: .drivers)
            try container.encode(self.platform, forKey: .platform)
            try container.encodeIfPresent(self.parentOrigin, forKey: .parentOrigin)
            try container.encodeIfPresent(self.deepLink, forKey: .deepLink)
            try container.encodeIfPresent(self.redirectUrl, forKey: .redirectUrl)
            try container.encodeIfPresent(self.locale, forKey: .locale)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case otp
            case ownerId = "owner_id"
            case authorizedPersonId = "authorized_person_id"
            case email
            case phone
            case birthdate
            case carSequenceNumber = "car_sequence_number"
            case customNumber = "custom_number"
            case makerCode = "maker_code"
            case modelCode = "model_code"
            case bodyTypeCode = "body_type_code"
            case isOwnershipTransfer = "is_ownership_transfer"
            case currentCarOwnerId = "current_car_owner_id"
            case carEstimatedCost = "car_estimated_cost"
            case carModelYear = "car_model_year"
            case startDate = "start_date"
            case drivers
            case platform
            case parentOrigin = "parent_origin"
            case deepLink = "deep_link"
            case redirectUrl = "redirect_url"
            case locale
        }
    }
}