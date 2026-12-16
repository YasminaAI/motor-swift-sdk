import Foundation
import Testing
import Api

@Suite("EmbedSessionsClient Wire Tests") struct EmbedSessionsClientWireTests {
    @Test func createEmbedSession1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": 1,
                  "quote_request_id": 42,
                  "platform": "web",
                  "embed_url": "https://.../embed?session=8TJLiR0YhE8ikWSH3N16br2Q4qDg0ozGu18c5c3E",
                  "expires_at": "2024-01-15T09:30:00Z"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = EmbedSession(
            id: Optional(1),
            quoteRequestId: Optional(42),
            platform: Optional(EmbedSessionPlatform.web),
            embedUrl: Optional("https://.../embed?session=8TJLiR0YhE8ikWSH3N16br2Q4qDg0ozGu18c5c3E"),
            expiresAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601))
        )
        let response = try await client.embedSessions.createEmbedSession(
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
                    PostEmbedSessionsRequestDriversItem(
                        ownerId: "2345678901",
                        birthdate: CalendarDate("1990-03-15")!,
                        drivingPercentage: 100
                    )
                ],
                platform: .web,
                parentOrigin: "https://www.example.com"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func showEmbedSession1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": 1,
                  "quote_request_id": 42,
                  "platform": "web",
                  "embed_url": "https://.../embed?session=8TJLiR0YhE8ikWSH3N16br2Q4qDg0ozGu18c5c3E",
                  "expires_at": "2024-01-15T09:30:00Z",
                  "parent_origin": "parent_origin",
                  "deep_link": "deep_link",
                  "locale": "locale",
                  "expired": true,
                  "first_opened_at": "2024-01-15T09:30:00Z",
                  "redirect_url": "redirect_url"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = GetEmbedSessionsIdResponse(
            id: Optional(1),
            quoteRequestId: Optional(42),
            platform: Optional(GetEmbedSessionsIdResponsePlatform.web),
            embedUrl: Optional("https://.../embed?session=8TJLiR0YhE8ikWSH3N16br2Q4qDg0ozGu18c5c3E"),
            expiresAt: Optional(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            parentOrigin: Optional(Nullable<String>.value("parent_origin")),
            deepLink: Optional(Nullable<String>.value("deep_link")),
            locale: Optional(Nullable<String>.value("locale")),
            expired: Optional(true),
            firstOpenedAt: Optional(Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601))),
            redirectUrl: Optional(Nullable<String>.value("redirect_url"))
        )
        let response = try await client.embedSessions.showEmbedSession(
            id: "1",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func storeVehiclePhotosForAnEmbedSession1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": 1,
                  "quote_request_id": 42,
                  "attachments": {
                    "front": "https://cdn.yasmina.ai/vehicle-photos/abc123.jpg",
                    "back": "https://cdn.yasmina.ai/vehicle-photos/def456.jpg",
                    "right": "https://cdn.yasmina.ai/vehicle-photos/ghi789.jpg",
                    "left": "https://cdn.yasmina.ai/vehicle-photos/jkl012.jpg",
                    "chassis": "https://cdn.yasmina.ai/vehicle-photos/mno345.jpg"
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
        let expectedResponse = PostEmbedSessionsIdPhotosResponse(
            id: Optional(1),
            quoteRequestId: Optional(42),
            attachments: Optional([
                "front": JSONValue.string("https://cdn.yasmina.ai/vehicle-photos/abc123.jpg"), 
                "back": JSONValue.string("https://cdn.yasmina.ai/vehicle-photos/def456.jpg"), 
                "right": JSONValue.string("https://cdn.yasmina.ai/vehicle-photos/ghi789.jpg"), 
                "left": JSONValue.string("https://cdn.yasmina.ai/vehicle-photos/jkl012.jpg"), 
                "chassis": JSONValue.string("https://cdn.yasmina.ai/vehicle-photos/mno345.jpg")
            ])
        )
        let response = try await client.embedSessions.storeVehiclePhotosForAnEmbedSession(
            id: "1",
            request: .init(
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