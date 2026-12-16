import Foundation

public final class VehicleLookupsClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Returns vehicle makers that have at least one model. Use the returned code when requesting a quote with a customs number.
    ///
    /// ```swift
    /// import Foundation
    /// import Api
    ///
    /// private func main() async throws {
    ///     let client = ApiClient(token: "<token>")
    ///
    ///     _ = try await client.vehicleLookups.listVehicleMakers(q: "Toyota")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter q: Case-insensitive English or Arabic name search. An exact numeric code is also accepted.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func listVehicleMakers(q: String? = nil, requestOptions: RequestOptions? = nil) async throws -> [VehicleLookupItem] {
        return try await httpClient.performRequest(
            method: .get,
            path: "/vehicle-makers",
            queryParams: [
                "q": q.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: [VehicleLookupItem].self
        )
    }

    /// Returns models belonging to the selected maker. The model code submitted in a customs-number quote must belong to its maker code.
    ///
    /// ```swift
    /// import Foundation
    /// import Api
    ///
    /// private func main() async throws {
    ///     let client = ApiClient(token: "<token>")
    ///
    ///     _ = try await client.vehicleLookups.listVehicleModels(
    ///         makerCode: 101,
    ///         q: "Toyota"
    ///     )
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter makerCode: Maker code returned by GET /vehicle-makers.
    /// - Parameter q: Case-insensitive English or Arabic name search. An exact numeric code is also accepted.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func listVehicleModels(makerCode: Int, q: String? = nil, requestOptions: RequestOptions? = nil) async throws -> [VehicleLookupItem] {
        return try await httpClient.performRequest(
            method: .get,
            path: "/vehicle-models",
            queryParams: [
                "maker_code": .int(makerCode), 
                "q": q.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: [VehicleLookupItem].self
        )
    }

    /// Returns body types accepted when requesting a quote with a customs number.
    ///
    /// ```swift
    /// import Foundation
    /// import Api
    ///
    /// private func main() async throws {
    ///     let client = ApiClient(token: "<token>")
    ///
    ///     _ = try await client.vehicleLookups.listVehicleBodyTypes(q: "Toyota")
    /// }
    ///
    /// try await main()
    /// ```
    ///
    /// - Parameter q: Case-insensitive English or Arabic name search. An exact numeric code is also accepted.
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func listVehicleBodyTypes(q: String? = nil, requestOptions: RequestOptions? = nil) async throws -> [VehicleLookupItem] {
        return try await httpClient.performRequest(
            method: .get,
            path: "/vehicle-body-types",
            queryParams: [
                "q": q.map { .string($0) }
            ],
            requestOptions: requestOptions,
            responseType: [VehicleLookupItem].self
        )
    }
}