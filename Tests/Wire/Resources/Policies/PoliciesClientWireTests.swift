import Foundation
import Testing
import Api

@Suite("PoliciesClient Wire Tests") struct PoliciesClientWireTests {
    @Test func showPolicy1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": 1234,
                  "status": 1,
                  "price": 6770.51,
                  "product_id": 6,
                  "provider_policy_id": "P/219/5515/26/3854847/00",
                  "provider_policy": "policies/00000000-0000-0000-0000-000000000000.pdf",
                  "policy_url": "https://<object-storage-host>/<bucket>/policies/00000000-0000-0000-0000-000000000000.pdf",
                  "invoice_url": "https://<object-storage-host>/<bucket>/policies/00000000-0000-0000-0000-000000000000_invoice.pdf",
                  "payment_link": "https://portal.yasmina.ai/short/XXXXX",
                  "redirect_url": "https://your-site.example/insurance-complete?order_id=12345",
                  "start_date": "2026-10-02",
                  "expiration_date": "2027-10-01",
                  "created_at": "2026-10-01T08:24:11Z",
                  "purchased_at": "2026-10-01T08:26:58Z",
                  "uploaded_at": "2026-10-01T08:27:12Z",
                  "meta_data": {
                    "insurance_type": "Comprehensive",
                    "insurance_company": "Malath",
                    "quote_request_id": 999,
                    "quote_reference_id": "00000000-0000-0000-0000-000000000000",
                    "quote_price_id": "00000000-0000-0000-0000-000000000000",
                    "quote_expiry_date": "2026-10-02T00:14:23Z",
                    "policy_start_date": "2026-10-02",
                    "new_owner_id": "1xxxxxxxxx",
                    "previous_owner_id": "7xxxxxxxxx",
                    "car_sequence_number": 123456789,
                    "custom_number": "custom_number",
                    "iban": "SAxxxxxxxxxxxxxxxxxxxxxx",
                    "benefits": [
                      "benefits"
                    ]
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
        let expectedResponse = Policy(
            id: Optional(1234),
            status: Optional(1),
            price: Optional(6770.51),
            productId: Optional(6),
            providerPolicyId: Optional(Nullable<String>.value("P/219/5515/26/3854847/00")),
            providerPolicy: Optional(Nullable<String>.value("policies/00000000-0000-0000-0000-000000000000.pdf")),
            policyUrl: Optional(Nullable<String>.value("https://<object-storage-host>/<bucket>/policies/00000000-0000-0000-0000-000000000000.pdf")),
            invoiceUrl: Optional(Nullable<String>.value("https://<object-storage-host>/<bucket>/policies/00000000-0000-0000-0000-000000000000_invoice.pdf")),
            paymentLink: Optional(Nullable<String>.value("https://portal.yasmina.ai/short/XXXXX")),
            redirectUrl: Optional(Nullable<String>.value("https://your-site.example/insurance-complete?order_id=12345")),
            startDate: Optional(CalendarDate("2026-10-02")!),
            expirationDate: Optional(CalendarDate("2027-10-01")!),
            createdAt: Optional(try! Date("2026-10-01T08:24:11Z", strategy: .iso8601)),
            purchasedAt: Optional(Nullable<Date>.value(try! Date("2026-10-01T08:26:58Z", strategy: .iso8601))),
            uploadedAt: Optional(Nullable<Date>.value(try! Date("2026-10-01T08:27:12Z", strategy: .iso8601))),
            metaData: Optional(PolicyMetaData(
                insuranceType: Optional("Comprehensive"),
                insuranceCompany: Optional("Malath"),
                quoteRequestId: Optional(999),
                quoteReferenceId: Optional("00000000-0000-0000-0000-000000000000"),
                quotePriceId: Optional("00000000-0000-0000-0000-000000000000"),
                quoteExpiryDate: Optional(try! Date("2026-10-02T00:14:23Z", strategy: .iso8601)),
                policyStartDate: Optional(CalendarDate("2026-10-02")!),
                newOwnerId: Optional("1xxxxxxxxx"),
                previousOwnerId: Optional(Nullable<String>.value("7xxxxxxxxx")),
                carSequenceNumber: Optional(Nullable<Int>.value(123456789)),
                customNumber: Optional(Nullable<String>.value("custom_number")),
                iban: Optional("SAxxxxxxxxxxxxxxxxxxxxxx"),
                benefits: Optional([
                    "benefits"
                ])
            ))
        )
        let response = try await client.policies.showPolicy(
            carPolicy: "1",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func listPolicies1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "current_page": 1,
                  "data": [
                    {
                      "id": 1234,
                      "status": 1,
                      "price": 6770.51,
                      "product_id": 6,
                      "provider_policy_id": "P/219/5515/26/3854847/00",
                      "provider_policy": "policies/00000000-0000-0000-0000-000000000000.pdf",
                      "policy_url": "https://<object-storage-host>/<bucket>/policies/00000000-0000-0000-0000-000000000000.pdf",
                      "invoice_url": "https://<object-storage-host>/<bucket>/policies/00000000-0000-0000-0000-000000000000_invoice.pdf",
                      "payment_link": "https://portal.yasmina.ai/short/XXXXX",
                      "redirect_url": "https://your-site.example/insurance-complete?order_id=12345",
                      "start_date": "2026-10-02",
                      "expiration_date": "2027-10-01",
                      "created_at": "2026-10-01T08:24:11Z",
                      "purchased_at": "2026-10-01T08:26:58Z",
                      "uploaded_at": "2026-10-01T08:27:12Z",
                      "meta_data": {
                        "insurance_type": "Comprehensive",
                        "insurance_company": "Malath",
                        "quote_request_id": 999,
                        "quote_reference_id": "00000000-0000-0000-0000-000000000000",
                        "quote_price_id": "00000000-0000-0000-0000-000000000000",
                        "quote_expiry_date": "2026-10-02T00:14:23Z",
                        "policy_start_date": "2026-10-02",
                        "new_owner_id": "1xxxxxxxxx",
                        "previous_owner_id": "7xxxxxxxxx",
                        "car_sequence_number": 123456789,
                        "iban": "SAxxxxxxxxxxxxxxxxxxxxxx",
                        "benefits": [
                          "benefits"
                        ]
                      }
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
                    "total_count": 12,
                    "total_price": 42850.75,
                    "by_month": {
                      "2026-06": {
                        "count": 12,
                        "total_price": 42850.75
                      }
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
        let expectedResponse = PaginatedPolicyResponse(
            currentPage: Optional(1),
            data: Optional([
                Policy(
                    id: Optional(1234),
                    status: Optional(1),
                    price: Optional(6770.51),
                    productId: Optional(6),
                    providerPolicyId: Optional(Nullable<String>.value("P/219/5515/26/3854847/00")),
                    providerPolicy: Optional(Nullable<String>.value("policies/00000000-0000-0000-0000-000000000000.pdf")),
                    policyUrl: Optional(Nullable<String>.value("https://<object-storage-host>/<bucket>/policies/00000000-0000-0000-0000-000000000000.pdf")),
                    invoiceUrl: Optional(Nullable<String>.value("https://<object-storage-host>/<bucket>/policies/00000000-0000-0000-0000-000000000000_invoice.pdf")),
                    paymentLink: Optional(Nullable<String>.value("https://portal.yasmina.ai/short/XXXXX")),
                    redirectUrl: Optional(Nullable<String>.value("https://your-site.example/insurance-complete?order_id=12345")),
                    startDate: Optional(CalendarDate("2026-10-02")!),
                    expirationDate: Optional(CalendarDate("2027-10-01")!),
                    createdAt: Optional(try! Date("2026-10-01T08:24:11Z", strategy: .iso8601)),
                    purchasedAt: Optional(Nullable<Date>.value(try! Date("2026-10-01T08:26:58Z", strategy: .iso8601))),
                    uploadedAt: Optional(Nullable<Date>.value(try! Date("2026-10-01T08:27:12Z", strategy: .iso8601))),
                    metaData: Optional(PolicyMetaData(
                        insuranceType: Optional("Comprehensive"),
                        insuranceCompany: Optional("Malath"),
                        quoteRequestId: Optional(999),
                        quoteReferenceId: Optional("00000000-0000-0000-0000-000000000000"),
                        quotePriceId: Optional("00000000-0000-0000-0000-000000000000"),
                        quoteExpiryDate: Optional(try! Date("2026-10-02T00:14:23Z", strategy: .iso8601)),
                        policyStartDate: Optional(CalendarDate("2026-10-02")!),
                        newOwnerId: Optional("1xxxxxxxxx"),
                        previousOwnerId: Optional(Nullable<String>.value("7xxxxxxxxx")),
                        carSequenceNumber: Optional(Nullable<Int>.value(123456789)),
                        iban: Optional("SAxxxxxxxxxxxxxxxxxxxxxx"),
                        benefits: Optional([
                            "benefits"
                        ])
                    ))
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
            aggregates: Optional(PolicyAggregates(
                totalCount: Optional(12),
                totalPrice: Optional(42850.75),
                byMonth: Optional([
                    "2026-06": PolicyMonthAggregate(
                        count: Optional(12),
                        totalPrice: Optional(42850.75)
                    )
                ])
            ))
        )
        let response = try await client.policies.listPolicies(
            dateFrom: CalendarDate("2026-06-01")!,
            dateTo: CalendarDate("2026-06-30")!,
            includeAggregates: true,
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func issuePolicy1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": 1234,
                  "status": 1,
                  "price": 6770.51,
                  "product_id": 6,
                  "provider_policy_id": "P/219/5515/26/3854847/00",
                  "provider_policy": "policies/00000000-0000-0000-0000-000000000000.pdf",
                  "policy_url": "https://<object-storage-host>/<bucket>/policies/00000000-0000-0000-0000-000000000000.pdf",
                  "invoice_url": "https://<object-storage-host>/<bucket>/policies/00000000-0000-0000-0000-000000000000_invoice.pdf",
                  "payment_link": "https://portal.yasmina.ai/short/XXXXX",
                  "redirect_url": "https://your-site.example/insurance-complete?order_id=12345",
                  "start_date": "2026-10-02",
                  "expiration_date": "2027-10-01",
                  "created_at": "2026-10-01T08:24:11Z",
                  "purchased_at": "2026-10-01T08:26:58Z",
                  "uploaded_at": "2026-10-01T08:27:12Z",
                  "meta_data": {
                    "insurance_type": "Comprehensive",
                    "insurance_company": "Malath",
                    "quote_request_id": 999,
                    "quote_reference_id": "00000000-0000-0000-0000-000000000000",
                    "quote_price_id": "00000000-0000-0000-0000-000000000000",
                    "quote_expiry_date": "2026-10-02T00:14:23Z",
                    "policy_start_date": "2026-10-02",
                    "new_owner_id": "1xxxxxxxxx",
                    "previous_owner_id": "7xxxxxxxxx",
                    "car_sequence_number": 123456789,
                    "custom_number": "custom_number",
                    "iban": "SAxxxxxxxxxxxxxxxxxxxxxx",
                    "benefits": [
                      "benefits"
                    ]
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
        let expectedResponse = Policy(
            id: Optional(1234),
            status: Optional(1),
            price: Optional(6770.51),
            productId: Optional(6),
            providerPolicyId: Optional(Nullable<String>.value("P/219/5515/26/3854847/00")),
            providerPolicy: Optional(Nullable<String>.value("policies/00000000-0000-0000-0000-000000000000.pdf")),
            policyUrl: Optional(Nullable<String>.value("https://<object-storage-host>/<bucket>/policies/00000000-0000-0000-0000-000000000000.pdf")),
            invoiceUrl: Optional(Nullable<String>.value("https://<object-storage-host>/<bucket>/policies/00000000-0000-0000-0000-000000000000_invoice.pdf")),
            paymentLink: Optional(Nullable<String>.value("https://portal.yasmina.ai/short/XXXXX")),
            redirectUrl: Optional(Nullable<String>.value("https://your-site.example/insurance-complete?order_id=12345")),
            startDate: Optional(CalendarDate("2026-10-02")!),
            expirationDate: Optional(CalendarDate("2027-10-01")!),
            createdAt: Optional(try! Date("2026-10-01T08:24:11Z", strategy: .iso8601)),
            purchasedAt: Optional(Nullable<Date>.value(try! Date("2026-10-01T08:26:58Z", strategy: .iso8601))),
            uploadedAt: Optional(Nullable<Date>.value(try! Date("2026-10-01T08:27:12Z", strategy: .iso8601))),
            metaData: Optional(PolicyMetaData(
                insuranceType: Optional("Comprehensive"),
                insuranceCompany: Optional("Malath"),
                quoteRequestId: Optional(999),
                quoteReferenceId: Optional("00000000-0000-0000-0000-000000000000"),
                quotePriceId: Optional("00000000-0000-0000-0000-000000000000"),
                quoteExpiryDate: Optional(try! Date("2026-10-02T00:14:23Z", strategy: .iso8601)),
                policyStartDate: Optional(CalendarDate("2026-10-02")!),
                newOwnerId: Optional("1xxxxxxxxx"),
                previousOwnerId: Optional(Nullable<String>.value("7xxxxxxxxx")),
                carSequenceNumber: Optional(Nullable<Int>.value(123456789)),
                customNumber: Optional(Nullable<String>.value("custom_number")),
                iban: Optional("SAxxxxxxxxxxxxxxxxxxxxxx"),
                benefits: Optional([
                    "benefits"
                ])
            ))
        )
        let response = try await client.policies.issuePolicy(
            request: .init(
                otp: "1234",
                quoteRequestId: 123,
                quoteReferenceId: "550e8400-e29b-41d4-a716-446655440000",
                quotePriceId: "550e8400-e29b-41d4-a716-446655440001"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}