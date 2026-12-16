import Foundation

public final class OtPsClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Sends a quote verification OTP to the provided email and phone number. The OTP remains valid for 8 hours and can be reused for multiple quote requests during that period. Requesting a new quote OTP invalidates the previous one.
    ///
    /// ```swift
    /// import Foundation
    /// import Api
    ///
    /// private func main() async throws {
    ///     let client = ApiClient(token: "<token>")
    ///
    ///     _ = try await client.otPs.requestOtpForQuoteVerification(request: .init(
    ///         email: "someone@example.com",
    ///         phone: "0501234567",
    ///         ownerId: "1012345678"
    ///     ))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func requestOtpForQuoteVerification(request: Requests.PostQuoteOtpRequest, requestOptions: RequestOptions? = nil) async throws -> Void {
        return try await httpClient.performRequest(
            method: .post,
            path: "/quote-otp",
            body: request,
            requestOptions: requestOptions
        )
    }

    /// Sends a separate policy issuance OTP. This OTP is valid for 15 minutes and must be submitted to POST /policies before it expires. The 8-hour quote OTP validity does not apply to policy issuance.
    ///
    /// ```swift
    /// import Foundation
    /// import Api
    ///
    /// private func main() async throws {
    ///     let client = ApiClient(token: "<token>")
    ///
    ///     _ = try await client.otPs.requestOtpForIssuingPolicy(request: .init(
    ///         email: "someone@example.com",
    ///         phone: "0501234567",
    ///         ownerId: "1012345678",
    ///         quoteRequestId: 123,
    ///         quoteReferenceId: "550e8400-e29b-41d4-a716-446655440000",
    ///         quotePriceId: "550e8400-e29b-41d4-a716-446655440001",
    ///         iban: "SA0380000000608010167519"
    ///     ))
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func requestOtpForIssuingPolicy(request: Requests.PostIssueOtpRequest, requestOptions: RequestOptions? = nil) async throws -> Void {
        return try await httpClient.performRequest(
            method: .post,
            path: "/issue-otp",
            body: request,
            requestOptions: requestOptions
        )
    }
}