import Foundation

public final class QuotesClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// ```swift
    /// import Foundation
    /// import Api
    ///
    /// private func main() async throws {
    ///     let client = ApiClient(token: "<token>")
    ///
    ///     _ = try await client.quotes.showQuote(id: "1")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func showQuote(id: String, requestOptions: RequestOptions? = nil) async throws -> QuoteResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/quote-requests/\(id)",
            requestOptions: requestOptions,
            responseType: QuoteResponse.self
        )
    }

    /// ```swift
    /// import Foundation
    /// import Api
    ///
    /// private func main() async throws {
    ///     let client = ApiClient(token: "<token>")
    ///
    ///     _ = try await client.quotes.deleteQuote(id: "1")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func deleteQuote(id: String, requestOptions: RequestOptions? = nil) async throws -> DeleteQuoteRequestsIdResponse {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/quote-requests/\(id)",
            requestOptions: requestOptions,
            responseType: DeleteQuoteRequestsIdResponse.self
        )
    }

    /// ```swift
    /// import Foundation
    /// import Api
    ///
    /// private func main() async throws {
    ///     let client = ApiClient(token: "<token>")
    ///
    ///     _ = try await client.quotes.listQuotes(
    ///         ownerId: "1234567890",
    ///         dateFrom: CalendarDate("2026-06-01")!,
    ///         dateTo: CalendarDate("2026-06-30")!,
    ///         perPage: 10,
    ///         includeAggregates: true
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter ownerId: Returns only the quote requests of this owner: the `owner_id` you sent when you requested the quotes.
    /// - Parameter dateFrom: Inclusive lower bound for quote request creation date.
    /// - Parameter dateTo: Inclusive upper bound for quote request creation date.
    /// - Parameter perPage: Number of quote requests to return per page.
    /// - Parameter includeAggregates: When true, includes quote request totals and monthly buckets for the filtered result set.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func listQuotes(ownerId: String? = nil, dateFrom: CalendarDate? = nil, dateTo: CalendarDate? = nil, perPage: Int? = nil, includeAggregates: Bool? = nil, requestOptions: RequestOptions? = nil) async throws -> PaginatedQuoteResponse {
        return try await httpClient.performRequest(
            method: .get,
            path: "/quote-requests",
            queryParams: [
                "owner_id": ownerId.map { .string($0) }, 
                "date_from": dateFrom.map { .calendarDate($0) }, 
                "date_to": dateTo.map { .calendarDate($0) }, 
                "per_page": perPage.map { .int($0) }, 
                "include_aggregates": includeAggregates.map { .bool($0) }
            ],
            requestOptions: requestOptions,
            responseType: PaginatedQuoteResponse.self
        )
    }

    /// For getting prices with benefits. 
    /// The Quote IDs can be used later to issue a policy
    ///
    /// ```swift
    /// import Foundation
    /// import Api
    ///
    /// private func main() async throws {
    ///     let client = ApiClient(token: "<token>")
    ///
    ///     _ = try await client.quotes.requestQuotes(request: .init(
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
    ///             PostQuoteRequestsRequestDriversItem(
    ///                 ownerId: "2345678901",
    ///                 birthdate: CalendarDate("1990-03-15")!,
    ///                 drivingPercentage: 100
    ///             )
    ///         ]
    ///     ))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func requestQuotes(request: Requests.PostQuoteRequestsRequest, requestOptions: RequestOptions? = nil) async throws -> QuoteResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/quote-requests",
            body: request,
            requestOptions: requestOptions,
            responseType: QuoteResponse.self
        )
    }

    /// Uploads the five vehicle photos required for comprehensive cover and registers them with the insurance provider against the selected quote. Call it before requesting the payment OTP: the provider downloads and checks every image during this call, so a photo it cannot read is rejected while the customer can still retake it, rather than after they have paid. All five are required together — a partial set is rejected. The provider keeps the first set of photos it accepts for a vehicle, so a later upload for the same vehicle still returns 200 with `already_registered: true` and leaves the registered photos as they are. The quote_price_id must belong to a comprehensive quote. In the embedded flow, photos stored with Store vehicle photos for an embed session are registered by the embed itself; you do not call this endpoint.
    ///
    /// ```swift
    /// import Foundation
    /// import Api
    ///
    /// private func main() async throws {
    ///     let client = ApiClient(token: "<token>")
    ///
    ///     _ = try await client.quotes.uploadVehiclePhotos(
    ///         id: "11",
    ///         request: .init(
    ///             quotePriceId: "quote_price_id",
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
    /// - Parameter id: ID of the quote request the photos belong to
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func uploadVehiclePhotos(id: String, request: Requests.PostQuoteRequestsIdAttachmentsRequest, requestOptions: RequestOptions? = nil) async throws -> PostQuoteRequestsIdAttachmentsResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/quote-requests/\(id)/attachments",
            contentType: .multipartFormData,
            body: request.asMultipartFormData(),
            requestOptions: requestOptions,
            responseType: PostQuoteRequestsIdAttachmentsResponse.self
        )
    }
}