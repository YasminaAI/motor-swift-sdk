import Foundation
import Testing
import Api

@Suite("QuotesClient Wire Tests") struct QuotesClientWireTests {
    @Test func showQuote1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": 1,
                  "quotes": [
                    {
                      "quote_reference_id": "6c7c18a7-ee89-49fe-9f7e-dde72ad809ce",
                      "company_name": "Al Rajhi Takaful",
                      "company_name_ar": "تكافل الراجحي",
                      "company_logo_url": "company_logo_url",
                      "square_company_logo_url": "square_company_logo_url",
                      "type": "TPL",
                      "insurance_type_display": "insurance_type_display",
                      "insurance_type_display_ar": "insurance_type_display_ar",
                      "fix_type": "workshop",
                      "vehicle_estimated_value": 45000,
                      "quote_expiry_date": "2026-10-09T22:03:56Z",
                      "prices": [
                        {
                          "quote_price_id": "f5d52340-3661-48af-b81a-028f251ef6a9",
                          "deductible": 500,
                          "subtotal": 5232.12,
                          "vat_percentage": 15,
                          "vat": 784.82,
                          "total": 6016.94
                        }
                      ],
                      "benefits": [
                        {
                          "quote_benefit_id": "67fe40ec-e7d0-f011-972d-005056a9891a",
                          "id": "600100",
                          "name": "Roadside assistance service",
                          "name_ar": "خدمة المساعدة على الطريق",
                          "amount": 10,
                          "vat": 1.5
                        }
                      ]
                    }
                  ],
                  "client_id": "client_id",
                  "attachments": {
                    "front": "front",
                    "back": "back",
                    "right": "right",
                    "left": "left",
                    "chassis": "chassis"
                  },
                  "created_at": "2024-01-15T09:30:00Z",
                  "updated_at": "2024-01-15T09:30:00Z",
                  "owner_id": "2234567890",
                  "phone": "phone",
                  "birthdate": "2023-01-15",
                  "car_sequence_number": 1,
                  "custom_number": "custom_number",
                  "maker_code": 1,
                  "model_code": 1,
                  "body_type_code": 1,
                  "is_ownership_transfer": true,
                  "car_estimated_cost": 1.1,
                  "car_model_year": 1,
                  "start_date": "2023-01-15",
                  "drivers": [
                    {
                      "owner_id": "owner_id",
                      "birthdate": "2023-01-15",
                      "driving_percentage": 1
                    }
                  ],
                  "email": "email",
                  "current_car_owner_id": "current_car_owner_id"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = QuoteResponse(
            id: Optional(1),
            quotes: Optional([
                CompanyQuote(
                    quoteReferenceId: Optional("6c7c18a7-ee89-49fe-9f7e-dde72ad809ce"),
                    companyName: Optional("Al Rajhi Takaful"),
                    companyNameAr: Optional("تكافل الراجحي"),
                    companyLogoUrl: Optional("company_logo_url"),
                    squareCompanyLogoUrl: Optional("square_company_logo_url"),
                    type: Optional(CompanyQuoteType.tpl),
                    insuranceTypeDisplay: Optional("insurance_type_display"),
                    insuranceTypeDisplayAr: Optional("insurance_type_display_ar"),
                    fixType: Optional("workshop"),
                    vehicleEstimatedValue: Optional(45000),
                    quoteExpiryDate: Optional(try! Date("2026-10-09T22:03:56Z", strategy: .iso8601)),
                    prices: Optional([
                        QuotePrice(
                            quotePriceId: Optional("f5d52340-3661-48af-b81a-028f251ef6a9"),
                            deductible: Optional(Nullable<Double>.value(500)),
                            subtotal: Optional(5232.12),
                            vatPercentage: Optional(15),
                            vat: Optional(784.82),
                            total: Optional(6016.94)
                        )
                    ]),
                    benefits: Optional([
                        Benefit(
                            quoteBenefitId: Optional("67fe40ec-e7d0-f011-972d-005056a9891a"),
                            id: Optional("600100"),
                            name: Optional("Roadside assistance service"),
                            nameAr: Optional("خدمة المساعدة على الطريق"),
                            amount: Optional(10),
                            vat: Optional(1.5)
                        )
                    ])
                )
            ]),
            clientId: Optional("client_id"),
            attachments: Optional(Nullable<QuoteResponseAttachments>.value(QuoteResponseAttachments(
                front: Optional("front"),
                back: Optional("back"),
                right: Optional("right"),
                left: Optional("left"),
                chassis: Optional("chassis")
            ))),
            createdAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            updatedAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            ownerId: Optional("2234567890"),
            phone: Optional("phone"),
            birthdate: Optional(CalendarDate("2023-01-15")!),
            carSequenceNumber: Optional(1),
            customNumber: Optional("custom_number"),
            makerCode: Optional(1),
            modelCode: Optional(1),
            bodyTypeCode: Optional(1),
            isOwnershipTransfer: Optional(true),
            carEstimatedCost: Optional(1.1),
            carModelYear: Optional(1),
            startDate: Optional(CalendarDate("2023-01-15")!),
            drivers: Optional([
                QuoteResponseDriversItem(
                    ownerId: Optional("owner_id"),
                    birthdate: Optional(CalendarDate("2023-01-15")!),
                    drivingPercentage: Optional(1)
                )
            ]),
            email: Optional("email"),
            currentCarOwnerId: Optional("current_car_owner_id")
        )
        let response = try await client.quotes.showQuote(
            id: "1",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func deleteQuote1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "message": "Quote deleted successfully."
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = DeleteQuoteRequestsIdResponse(
            message: Optional("Quote deleted successfully.")
        )
        let response = try await client.quotes.deleteQuote(
            id: "1",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func listQuotes1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "current_page": 1,
                  "data": [
                    {
                      "id": 1,
                      "quotes": [
                        {
                          "quote_reference_id": "6c7c18a7-ee89-49fe-9f7e-dde72ad809ce",
                          "company_name": "Al Rajhi Takaful",
                          "company_name_ar": "تكافل الراجحي",
                          "fix_type": "workshop",
                          "vehicle_estimated_value": 45000,
                          "quote_expiry_date": "2026-10-09T22:03:56Z",
                          "prices": [
                            {
                              "quote_price_id": "f5d52340-3661-48af-b81a-028f251ef6a9",
                              "deductible": 500,
                              "subtotal": 5232.12,
                              "vat_percentage": 15,
                              "vat": 784.82,
                              "total": 6016.94
                            }
                          ],
                          "benefits": [
                            {
                              "quote_benefit_id": "67fe40ec-e7d0-f011-972d-005056a9891a",
                              "id": "600100",
                              "name": "Roadside assistance service",
                              "name_ar": "خدمة المساعدة على الطريق",
                              "amount": 10,
                              "vat": 1.5
                            }
                          ]
                        }
                      ],
                      "client_id": "client_id",
                      "created_at": "2024-01-15T09:30:00Z",
                      "updated_at": "2024-01-15T09:30:00Z",
                      "owner_id": "2234567890",
                      "phone": "phone",
                      "birthdate": "2023-01-15",
                      "car_sequence_number": 1,
                      "custom_number": "custom_number",
                      "maker_code": 1,
                      "model_code": 1,
                      "body_type_code": 1,
                      "is_ownership_transfer": true,
                      "car_estimated_cost": 1.1,
                      "car_model_year": 1,
                      "start_date": "2023-01-15",
                      "drivers": [
                        {}
                      ],
                      "email": "email",
                      "current_car_owner_id": "current_car_owner_id"
                    }
                  ],
                  "first_page_url": "first_page_url",
                  "from": 1,
                  "last_page": 1,
                  "last_page_url": "last_page_url",
                  "links": [
                    {
                      "url": "url",
                      "label": "label",
                      "active": true
                    }
                  ],
                  "next_page_url": "next_page_url",
                  "path": "path",
                  "per_page": 1,
                  "prev_page_url": "prev_page_url",
                  "to": 1,
                  "total": 1,
                  "aggregates": {
                    "total_count": 24,
                    "by_month": {
                      "2026-06": 24
                    }
                  }
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = PaginatedQuoteResponse(
            currentPage: Optional(1),
            data: Optional([
                QuoteResponse(
                    id: Optional(1),
                    quotes: Optional([
                        CompanyQuote(
                            quoteReferenceId: Optional("6c7c18a7-ee89-49fe-9f7e-dde72ad809ce"),
                            companyName: Optional("Al Rajhi Takaful"),
                            companyNameAr: Optional("تكافل الراجحي"),
                            fixType: Optional("workshop"),
                            vehicleEstimatedValue: Optional(45000),
                            quoteExpiryDate: Optional(try! Date("2026-10-09T22:03:56Z", strategy: .iso8601)),
                            prices: Optional([
                                QuotePrice(
                                    quotePriceId: Optional("f5d52340-3661-48af-b81a-028f251ef6a9"),
                                    deductible: Optional(Nullable<Double>.value(500)),
                                    subtotal: Optional(5232.12),
                                    vatPercentage: Optional(15),
                                    vat: Optional(784.82),
                                    total: Optional(6016.94)
                                )
                            ]),
                            benefits: Optional([
                                Benefit(
                                    quoteBenefitId: Optional("67fe40ec-e7d0-f011-972d-005056a9891a"),
                                    id: Optional("600100"),
                                    name: Optional("Roadside assistance service"),
                                    nameAr: Optional("خدمة المساعدة على الطريق"),
                                    amount: Optional(10),
                                    vat: Optional(1.5)
                                )
                            ])
                        )
                    ]),
                    clientId: Optional("client_id"),
                    createdAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    updatedAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    ownerId: Optional("2234567890"),
                    phone: Optional("phone"),
                    birthdate: Optional(CalendarDate("2023-01-15")!),
                    carSequenceNumber: Optional(1),
                    customNumber: Optional("custom_number"),
                    makerCode: Optional(1),
                    modelCode: Optional(1),
                    bodyTypeCode: Optional(1),
                    isOwnershipTransfer: Optional(true),
                    carEstimatedCost: Optional(1.1),
                    carModelYear: Optional(1),
                    startDate: Optional(CalendarDate("2023-01-15")!),
                    drivers: Optional([
                        QuoteResponseDriversItem(

                        )
                    ]),
                    email: Optional("email"),
                    currentCarOwnerId: Optional("current_car_owner_id")
                )
            ]),
            firstPageUrl: Optional("first_page_url"),
            from: Optional(Nullable<Int>.value(1)),
            lastPage: Optional(1),
            lastPageUrl: Optional("last_page_url"),
            links: Optional([
                PaginationLink(
                    url: Optional(Nullable<String>.value("url")),
                    label: Optional("label"),
                    active: Optional(true)
                )
            ]),
            nextPageUrl: Optional(Nullable<String>.value("next_page_url")),
            path: Optional("path"),
            perPage: Optional(1),
            prevPageUrl: Optional(Nullable<String>.value("prev_page_url")),
            to: Optional(Nullable<Int>.value(1)),
            total: Optional(1),
            aggregates: Optional(QuoteRequestAggregates(
                totalCount: Optional(24),
                byMonth: Optional([
                    "2026-06": 24
                ])
            ))
        )
        let response = try await client.quotes.listQuotes(
            ownerId: "1234567890",
            dateFrom: CalendarDate("2026-06-01")!,
            dateTo: CalendarDate("2026-06-30")!,
            perPage: 10,
            includeAggregates: true,
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func requestQuotes1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": 1,
                  "quotes": [
                    {
                      "quote_reference_id": "6c7c18a7-ee89-49fe-9f7e-dde72ad809ce",
                      "company_name": "Al Rajhi Takaful",
                      "company_name_ar": "تكافل الراجحي",
                      "company_logo_url": "company_logo_url",
                      "square_company_logo_url": "square_company_logo_url",
                      "type": "TPL",
                      "insurance_type_display": "insurance_type_display",
                      "insurance_type_display_ar": "insurance_type_display_ar",
                      "fix_type": "workshop",
                      "vehicle_estimated_value": 45000,
                      "quote_expiry_date": "2026-10-09T22:03:56Z",
                      "prices": [
                        {
                          "quote_price_id": "f5d52340-3661-48af-b81a-028f251ef6a9",
                          "deductible": 500,
                          "subtotal": 5232.12,
                          "vat_percentage": 15,
                          "vat": 784.82,
                          "total": 6016.94
                        }
                      ],
                      "benefits": [
                        {
                          "quote_benefit_id": "67fe40ec-e7d0-f011-972d-005056a9891a",
                          "id": "600100",
                          "name": "Roadside assistance service",
                          "name_ar": "خدمة المساعدة على الطريق",
                          "amount": 10,
                          "vat": 1.5
                        }
                      ]
                    }
                  ],
                  "client_id": "client_id",
                  "attachments": {
                    "front": "front",
                    "back": "back",
                    "right": "right",
                    "left": "left",
                    "chassis": "chassis"
                  },
                  "created_at": "2024-01-15T09:30:00Z",
                  "updated_at": "2024-01-15T09:30:00Z",
                  "owner_id": "2234567890",
                  "phone": "phone",
                  "birthdate": "2023-01-15",
                  "car_sequence_number": 1,
                  "custom_number": "custom_number",
                  "maker_code": 1,
                  "model_code": 1,
                  "body_type_code": 1,
                  "is_ownership_transfer": true,
                  "car_estimated_cost": 1.1,
                  "car_model_year": 1,
                  "start_date": "2023-01-15",
                  "drivers": [
                    {
                      "owner_id": "owner_id",
                      "birthdate": "2023-01-15",
                      "driving_percentage": 1
                    }
                  ],
                  "email": "email",
                  "current_car_owner_id": "current_car_owner_id"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = QuoteResponse(
            id: Optional(1),
            quotes: Optional([
                CompanyQuote(
                    quoteReferenceId: Optional("6c7c18a7-ee89-49fe-9f7e-dde72ad809ce"),
                    companyName: Optional("Al Rajhi Takaful"),
                    companyNameAr: Optional("تكافل الراجحي"),
                    companyLogoUrl: Optional("company_logo_url"),
                    squareCompanyLogoUrl: Optional("square_company_logo_url"),
                    type: Optional(CompanyQuoteType.tpl),
                    insuranceTypeDisplay: Optional("insurance_type_display"),
                    insuranceTypeDisplayAr: Optional("insurance_type_display_ar"),
                    fixType: Optional("workshop"),
                    vehicleEstimatedValue: Optional(45000),
                    quoteExpiryDate: Optional(try! Date("2026-10-09T22:03:56Z", strategy: .iso8601)),
                    prices: Optional([
                        QuotePrice(
                            quotePriceId: Optional("f5d52340-3661-48af-b81a-028f251ef6a9"),
                            deductible: Optional(Nullable<Double>.value(500)),
                            subtotal: Optional(5232.12),
                            vatPercentage: Optional(15),
                            vat: Optional(784.82),
                            total: Optional(6016.94)
                        )
                    ]),
                    benefits: Optional([
                        Benefit(
                            quoteBenefitId: Optional("67fe40ec-e7d0-f011-972d-005056a9891a"),
                            id: Optional("600100"),
                            name: Optional("Roadside assistance service"),
                            nameAr: Optional("خدمة المساعدة على الطريق"),
                            amount: Optional(10),
                            vat: Optional(1.5)
                        )
                    ])
                )
            ]),
            clientId: Optional("client_id"),
            attachments: Optional(Nullable<QuoteResponseAttachments>.value(QuoteResponseAttachments(
                front: Optional("front"),
                back: Optional("back"),
                right: Optional("right"),
                left: Optional("left"),
                chassis: Optional("chassis")
            ))),
            createdAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            updatedAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            ownerId: Optional("2234567890"),
            phone: Optional("phone"),
            birthdate: Optional(CalendarDate("2023-01-15")!),
            carSequenceNumber: Optional(1),
            customNumber: Optional("custom_number"),
            makerCode: Optional(1),
            modelCode: Optional(1),
            bodyTypeCode: Optional(1),
            isOwnershipTransfer: Optional(true),
            carEstimatedCost: Optional(1.1),
            carModelYear: Optional(1),
            startDate: Optional(CalendarDate("2023-01-15")!),
            drivers: Optional([
                QuoteResponseDriversItem(
                    ownerId: Optional("owner_id"),
                    birthdate: Optional(CalendarDate("2023-01-15")!),
                    drivingPercentage: Optional(1)
                )
            ]),
            email: Optional("email"),
            currentCarOwnerId: Optional("current_car_owner_id")
        )
        let response = try await client.quotes.requestQuotes(
            request: .init(
                otp: "1234",
                ownerId: "7001234567",
                authorizedPersonId: "1012345678",
                email: "fleet@example.com",
                phone: "0500000000",
                carSequenceNumber: "123456789",
                isOwnershipTransfer: false,
                carEstimatedCost: 45000,
                carModelYear: 2024,
                drivers: [
                    PostQuoteRequestsRequestDriversItem(
                        ownerId: "2345678901",
                        birthdate: CalendarDate("1990-03-15")!,
                        drivingPercentage: 100
                    )
                ]
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func uploadVehiclePhotos1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "attachments": {
                    "front": "https://cdn.yasmina.ai/vehicle-photos/abc123.jpg",
                    "back": "https://cdn.yasmina.ai/vehicle-photos/def456.jpg",
                    "right": "https://cdn.yasmina.ai/vehicle-photos/ghi789.jpg",
                    "left": "https://cdn.yasmina.ai/vehicle-photos/jkl012.jpg",
                    "chassis": "https://cdn.yasmina.ai/vehicle-photos/mno345.jpg"
                  },
                  "already_registered": false
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = PostQuoteRequestsIdAttachmentsResponse(
            attachments: Optional([
                "front": JSONValue.string("https://cdn.yasmina.ai/vehicle-photos/abc123.jpg"), 
                "back": JSONValue.string("https://cdn.yasmina.ai/vehicle-photos/def456.jpg"), 
                "right": JSONValue.string("https://cdn.yasmina.ai/vehicle-photos/ghi789.jpg"), 
                "left": JSONValue.string("https://cdn.yasmina.ai/vehicle-photos/jkl012.jpg"), 
                "chassis": JSONValue.string("https://cdn.yasmina.ai/vehicle-photos/mno345.jpg")
            ]),
            alreadyRegistered: Optional(false)
        )
        let response = try await client.quotes.uploadVehiclePhotos(
            id: "11",
            request: .init(
                quotePriceId: "quote_price_id",
                front: .init(data: Data("".utf8)),
                back: .init(data: Data("".utf8)),
                right: .init(data: Data("".utf8)),
                left: .init(data: Data("".utf8)),
                chassis: .init(data: Data("".utf8))
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}