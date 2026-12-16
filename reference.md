# Reference
## VehicleLookups
<details><summary><code>client.vehicleLookups.<a href="/Sources/Resources/VehicleLookups/VehicleLookupsClient.swift">listVehicleMakers</a>(q: String?, requestOptions: RequestOptions?) -> [VehicleLookupItem]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns vehicle makers that have at least one model. Use the returned code when requesting a quote with a customs number.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(token: "<token>")

    _ = try await client.vehicleLookups.listVehicleMakers(q: "Toyota")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**q:** `String?` — Case-insensitive English or Arabic name search. An exact numeric code is also accepted.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.vehicleLookups.<a href="/Sources/Resources/VehicleLookups/VehicleLookupsClient.swift">listVehicleModels</a>(makerCode: Int, q: String?, requestOptions: RequestOptions?) -> [VehicleLookupItem]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns models belonging to the selected maker. The model code submitted in a customs-number quote must belong to its maker code.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(token: "<token>")

    _ = try await client.vehicleLookups.listVehicleModels(
        makerCode: 101,
        q: "Toyota"
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**makerCode:** `Int` — Maker code returned by GET /vehicle-makers.
    
</dd>
</dl>

<dl>
<dd>

**q:** `String?` — Case-insensitive English or Arabic name search. An exact numeric code is also accepted.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.vehicleLookups.<a href="/Sources/Resources/VehicleLookups/VehicleLookupsClient.swift">listVehicleBodyTypes</a>(q: String?, requestOptions: RequestOptions?) -> [VehicleLookupItem]</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns body types accepted when requesting a quote with a customs number.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(token: "<token>")

    _ = try await client.vehicleLookups.listVehicleBodyTypes(q: "Toyota")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**q:** `String?` — Case-insensitive English or Arabic name search. An exact numeric code is also accepted.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Quotes
<details><summary><code>client.quotes.<a href="/Sources/Resources/Quotes/QuotesClient.swift">showQuote</a>(id: String, requestOptions: RequestOptions?) -> QuoteResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(token: "<token>")

    _ = try await client.quotes.showQuote(id: "1")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.quotes.<a href="/Sources/Resources/Quotes/QuotesClient.swift">deleteQuote</a>(id: String, requestOptions: RequestOptions?) -> DeleteQuoteRequestsIdResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(token: "<token>")

    _ = try await client.quotes.deleteQuote(id: "1")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.quotes.<a href="/Sources/Resources/Quotes/QuotesClient.swift">listQuotes</a>(ownerId: String?, dateFrom: CalendarDate?, dateTo: CalendarDate?, perPage: Int?, includeAggregates: Bool?, requestOptions: RequestOptions?) -> PaginatedQuoteResponse</code></summary>
<dl>
<dd>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(token: "<token>")

    _ = try await client.quotes.listQuotes(
        ownerId: "1234567890",
        dateFrom: CalendarDate("2026-06-01")!,
        dateTo: CalendarDate("2026-06-30")!,
        perPage: 10,
        includeAggregates: true
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**ownerId:** `String?` — Returns only the quote requests of this owner: the `owner_id` you sent when you requested the quotes.
    
</dd>
</dl>

<dl>
<dd>

**dateFrom:** `CalendarDate?` — Inclusive lower bound for quote request creation date.
    
</dd>
</dl>

<dl>
<dd>

**dateTo:** `CalendarDate?` — Inclusive upper bound for quote request creation date.
    
</dd>
</dl>

<dl>
<dd>

**perPage:** `Int?` — Number of quote requests to return per page.
    
</dd>
</dl>

<dl>
<dd>

**includeAggregates:** `Bool?` — When true, includes quote request totals and monthly buckets for the filtered result set.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.quotes.<a href="/Sources/Resources/Quotes/QuotesClient.swift">requestQuotes</a>(request: Requests.PostQuoteRequestsRequest, requestOptions: RequestOptions?) -> QuoteResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

For getting prices with benefits. 
The Quote IDs can be used later to issue a policy
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(token: "<token>")

    _ = try await client.quotes.requestQuotes(request: .init(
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
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Requests.PostQuoteRequestsRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.quotes.<a href="/Sources/Resources/Quotes/QuotesClient.swift">uploadVehiclePhotos</a>(id: String, request: Requests.PostQuoteRequestsIdAttachmentsRequest, requestOptions: RequestOptions?) -> PostQuoteRequestsIdAttachmentsResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Uploads the five vehicle photos required for comprehensive cover and registers them with the insurance provider against the selected quote. Call it before requesting the payment OTP: the provider downloads and checks every image during this call, so a photo it cannot read is rejected while the customer can still retake it, rather than after they have paid. All five are required together — a partial set is rejected. The provider keeps the first set of photos it accepts for a vehicle, so a later upload for the same vehicle still returns 200 with `already_registered: true` and leaves the registered photos as they are. The quote_price_id must belong to a comprehensive quote. In the embedded flow, photos stored with Store vehicle photos for an embed session are registered by the embed itself; you do not call this endpoint.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(token: "<token>")

    _ = try await client.quotes.uploadVehiclePhotos(
        id: "11",
        request: .init(
            quotePriceId: "quote_price_id",
            front: .init(data: Data("".utf8)),
            back: .init(data: Data("".utf8)),
            right: .init(data: Data("".utf8)),
            left: .init(data: Data("".utf8)),
            chassis: .init(data: Data("".utf8))
        )
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — ID of the quote request the photos belong to
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.PostQuoteRequestsIdAttachmentsRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## EmbedSessions
<details><summary><code>client.embedSessions.<a href="/Sources/Resources/EmbedSessions/EmbedSessionsClient.swift">createEmbedSession</a>(request: Requests.PostEmbedSessionsRequest, requestOptions: RequestOptions?) -> EmbedSession</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Requests quotes and opens an embeddable session on them in one call, and returns a URL to put in an iframe or a WebView. Takes everything Request Quotes takes, plus where the session will run.

The customer compares quotes, chooses add-ons, gives a payout account, uploads vehicle photos and verifies by OTP inside the embed. The issued policy and its payment link are handed back to your page or your app.

To show the quotes again after the hour is up, call this again with the same payload. The quote OTP stays valid for hours, so the customer is not asked to verify twice.

Register the sites and app links a session may be opened for in API Management first.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(token: "<token>")

    _ = try await client.embedSessions.createEmbedSession(request: .init(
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
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Requests.PostEmbedSessionsRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.embedSessions.<a href="/Sources/Resources/EmbedSessions/EmbedSessionsClient.swift">showEmbedSession</a>(id: String, requestOptions: RequestOptions?) -> GetEmbedSessionsIdResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Returns a session you created earlier, including its URL and whether it has expired.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(token: "<token>")

    _ = try await client.embedSessions.showEmbedSession(id: "1")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — The session id returned when it was created.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.embedSessions.<a href="/Sources/Resources/EmbedSessions/EmbedSessionsClient.swift">storeVehiclePhotosForAnEmbedSession</a>(id: String, request: Requests.PostEmbedSessionsIdPhotosRequest, requestOptions: RequestOptions?) -> PostEmbedSessionsIdPhotosResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

**Embedded flow only.** If your site or app already holds the five vehicle photos comprehensive cover needs, hand them over here after opening the session and before the customer opens the embed. The customer is then not asked to upload photos inside the frame: Yasmina registers this set with the insurance provider itself, against whichever quotation the customer picks.

Same files and limits as Upload vehicle photos, without a `quote_price_id`. The photos are checked and stored only; nothing is sent to the provider by this call. All five are required together, and calling it again replaces the stored set.

Do not use this from a server-to-server integration: there, upload the photos against the selected quote with Upload vehicle photos.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(token: "<token>")

    _ = try await client.embedSessions.storeVehiclePhotosForAnEmbedSession(
        id: "1",
        request: .init(
            front: .init(data: Data("".utf8)),
            back: .init(data: Data("".utf8)),
            right: .init(data: Data("".utf8)),
            left: .init(data: Data("".utf8)),
            chassis: .init(data: Data("".utf8))
        )
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**id:** `String` — The session id returned when it was created.
    
</dd>
</dl>

<dl>
<dd>

**request:** `Requests.PostEmbedSessionsIdPhotosRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## Policies
<details><summary><code>client.policies.<a href="/Sources/Resources/Policies/PoliciesClient.swift">showPolicy</a>(carPolicy: String, requestOptions: RequestOptions?) -> Policy</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Show a specific policy
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(token: "<token>")

    _ = try await client.policies.showPolicy(carPolicy: "1")
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**carPolicy:** `String` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.policies.<a href="/Sources/Resources/Policies/PoliciesClient.swift">listPolicies</a>(quoteRequestId: Int?, quotePriceId: String?, providerPolicyId: Int?, carSequenceNumber: String?, newOwnerId: String?, previousOwnerId: String?, status: Int?, minPrice: Double?, maxPrice: Double?, perPage: Int?, dateFrom: CalendarDate?, dateTo: CalendarDate?, includeAggregates: Bool?, requestOptions: RequestOptions?) -> PaginatedPolicyResponse</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Listing requested policies
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(token: "<token>")

    _ = try await client.policies.listPolicies(
        dateFrom: CalendarDate("2026-06-01")!,
        dateTo: CalendarDate("2026-06-30")!,
        includeAggregates: true
    )
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**quoteRequestId:** `Int?` 
    
</dd>
</dl>

<dl>
<dd>

**quotePriceId:** `String?` 
    
</dd>
</dl>

<dl>
<dd>

**providerPolicyId:** `Int?` 
    
</dd>
</dl>

<dl>
<dd>

**carSequenceNumber:** `String?` 
    
</dd>
</dl>

<dl>
<dd>

**newOwnerId:** `String?` 
    
</dd>
</dl>

<dl>
<dd>

**previousOwnerId:** `String?` 
    
</dd>
</dl>

<dl>
<dd>

**status:** `Int?` 
    
</dd>
</dl>

<dl>
<dd>

**minPrice:** `Double?` 
    
</dd>
</dl>

<dl>
<dd>

**maxPrice:** `Double?` 
    
</dd>
</dl>

<dl>
<dd>

**perPage:** `Int?` 
    
</dd>
</dl>

<dl>
<dd>

**dateFrom:** `CalendarDate?` — Inclusive lower bound for the policy date. For issued policies (`status=1`), this filters by `uploaded_at` (the provider policy issue timestamp) and falls back to `created_at` when `uploaded_at` is unavailable. For other statuses, this filters by `created_at`.
    
</dd>
</dl>

<dl>
<dd>

**dateTo:** `CalendarDate?` — Inclusive upper bound for the policy date. For issued policies (`status=1`), this filters by `uploaded_at` (the provider policy issue timestamp) and falls back to `created_at` when `uploaded_at` is unavailable. For other statuses, this filters by `created_at`.
    
</dd>
</dl>

<dl>
<dd>

**includeAggregates:** `Bool?` — When true, includes policy totals, total price, and monthly buckets for the filtered result set.
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.policies.<a href="/Sources/Resources/Policies/PoliciesClient.swift">issuePolicy</a>(request: Requests.PostPoliciesRequest, requestOptions: RequestOptions?) -> Policy</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

For issuing a new policy
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(token: "<token>")

    _ = try await client.policies.issuePolicy(request: .init(
        otp: "1234",
        quoteRequestId: 123,
        quoteReferenceId: "550e8400-e29b-41d4-a716-446655440000",
        quotePriceId: "550e8400-e29b-41d4-a716-446655440001"
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Requests.PostPoliciesRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

## OtPs
<details><summary><code>client.otPs.<a href="/Sources/Resources/OtPs/OtPsClient.swift">requestOtpForQuoteVerification</a>(request: Requests.PostQuoteOtpRequest, requestOptions: RequestOptions?) -> Void</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Sends a quote verification OTP to the provided email and phone number. The OTP remains valid for 8 hours and can be reused for multiple quote requests during that period. Requesting a new quote OTP invalidates the previous one.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(token: "<token>")

    _ = try await client.otPs.requestOtpForQuoteVerification(request: .init(
        email: "someone@example.com",
        phone: "0501234567",
        ownerId: "1012345678"
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Requests.PostQuoteOtpRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

<details><summary><code>client.otPs.<a href="/Sources/Resources/OtPs/OtPsClient.swift">requestOtpForIssuingPolicy</a>(request: Requests.PostIssueOtpRequest, requestOptions: RequestOptions?) -> Void</code></summary>
<dl>
<dd>

#### 📝 Description

<dl>
<dd>

<dl>
<dd>

Sends a separate policy issuance OTP. This OTP is valid for 15 minutes and must be submitted to POST /policies before it expires. The 8-hour quote OTP validity does not apply to policy issuance.
</dd>
</dl>
</dd>
</dl>

#### 🔌 Usage

<dl>
<dd>

<dl>
<dd>

```swift
import Foundation
import Api

private func main() async throws {
    let client = ApiClient(token: "<token>")

    _ = try await client.otPs.requestOtpForIssuingPolicy(request: .init(
        email: "someone@example.com",
        phone: "0501234567",
        ownerId: "1012345678",
        quoteRequestId: 123,
        quoteReferenceId: "550e8400-e29b-41d4-a716-446655440000",
        quotePriceId: "550e8400-e29b-41d4-a716-446655440001",
        iban: "SA0380000000608010167519"
    ))
}

try await main()
```
</dd>
</dl>
</dd>
</dl>

#### ⚙️ Parameters

<dl>
<dd>

<dl>
<dd>

**request:** `Requests.PostIssueOtpRequest` 
    
</dd>
</dl>

<dl>
<dd>

**requestOptions:** `RequestOptions?` — Additional options for configuring the request, such as custom headers or timeout settings.
    
</dd>
</dl>
</dd>
</dl>


</dd>
</dl>
</details>

