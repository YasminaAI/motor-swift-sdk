import Foundation

public final class EmbedSessionsClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Requests quotes and opens an embeddable session on them in one call, and returns a URL to put in an iframe or a WebView. Takes everything Request Quotes takes, plus where the session will run.
    ///
    /// The customer compares quotes, chooses add-ons, gives a payout account, uploads vehicle photos and verifies by OTP inside the embed. The issued policy and its payment link are handed back to your page or your app.
    ///
    /// To show the quotes again after the hour is up, call this again with the same payload. The quote OTP stays valid for hours, so the customer is not asked to verify twice.
    ///
    /// Register the sites and app links a session may be opened for in API Management first.
    ///
    /// ```swift
    /// import Foundation
    /// import Api
    ///
    /// private func main() async throws {
    ///     let client = ApiClient(token: "<token>")
    ///
    ///     _ = try await client.embedSessions.createEmbedSession(request: .init(
    ///         otp: "1234",
    ///         ownerId: "7001234567",
    ///         authorizedPersonId: "1012345678",
    ///         email: "fleet@example.com",
    ///         phone: "0500000000",
    ///         carSequenceNumber: "123456789",
    ///         isOwnershipTransfer: false,
    ///         carEstimatedCost: 45000,
    ///         carModelYear: 2024,
    ///         drivers: [
    ///             PostEmbedSessionsRequestDriversItem(
    ///                 ownerId: "2345678901",
    ///                 birthdate: CalendarDate("1990-03-15")!,
    ///                 drivingPercentage: 100
    ///             )
    ///         ],
    ///         platform: .web,
    ///         parentOrigin: "https://www.example.com"
    ///     ))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func createEmbedSession(request: Requests.PostEmbedSessionsRequest, requestOptions: RequestOptions? = nil) async throws -> EmbedSession {
        return try await httpClient.performRequest(
            method: .post,
            path: "/embed-sessions",
            body: request,
            requestOptions: requestOptions,
            responseType: EmbedSession.self
        )
    }

    /// Returns a session you created earlier, including its URL and whether it has expired.
    ///
    /// ```swift
    /// import Foundation
    /// import Api
    ///
    /// private func main() async throws {
    ///     let client = ApiClient(token: "<token>")
    ///
    ///     _ = try await client.embedSessions.showEmbedSession(id: "1")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter id: The session id returned when it was created.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func showEmbedSession(id: String, requestOptions: RequestOptions? = nil) async throws -> GetEmbedSessionsIdResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/embed-sessions/\(id)",
            requestOptions: requestOptions,
            responseType: GetEmbedSessionsIdResponse.self
        )
    }

    /// **Embedded flow only.** If your site or app already holds the five vehicle photos comprehensive cover needs, hand them over here after opening the session and before the customer opens the embed. The customer is then not asked to upload photos inside the frame: Yasmina registers this set with the insurance provider itself, against whichever quotation the customer picks.
    ///
    /// Same files and limits as Upload vehicle photos, without a `quote_price_id`. The photos are checked and stored only; nothing is sent to the provider by this call. All five are required together, and calling it again replaces the stored set.
    ///
    /// Do not use this from a server-to-server integration: there, upload the photos against the selected quote with Upload vehicle photos.
    ///
    /// ```swift
    /// import Foundation
    /// import Api
    ///
    /// private func main() async throws {
    ///     let client = ApiClient(token: "<token>")
    ///
    ///     _ = try await client.embedSessions.storeVehiclePhotosForAnEmbedSession(
    ///         id: "1",
    ///         request: .init(
    ///             front: .init(data: Data("".utf8)),
    ///             back: .init(data: Data("".utf8)),
    ///             right: .init(data: Data("".utf8)),
    ///             left: .init(data: Data("".utf8)),
    ///             chassis: .init(data: Data("".utf8))
    ///         )
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter id: The session id returned when it was created.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func storeVehiclePhotosForAnEmbedSession(id: String, request: Requests.PostEmbedSessionsIdPhotosRequest, requestOptions: RequestOptions? = nil) async throws -> PostEmbedSessionsIdPhotosResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/embed-sessions/\(id)/photos",
            contentType: .multipartFormData,
            body: request.asMultipartFormData(),
            requestOptions: requestOptions,
            responseType: PostEmbedSessionsIdPhotosResponse.self
        )
    }
}