import Foundation
import Testing
import Api

@Suite("VehicleLookupsClient Wire Tests") struct VehicleLookupsClientWireTests {
    @Test func listVehicleMakers1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                [
                  {
                    "code": 101,
                    "name_en": "Toyota",
                    "name_ar": "تويوتا"
                  }
                ]
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = [
            VehicleLookupItem(
                code: 101,
                nameEn: Nullable<String>.value("Toyota"),
                nameAr: Nullable<String>.value("تويوتا")
            )
        ]
        let response = try await client.vehicleLookups.listVehicleMakers(
            q: "Toyota",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func listVehicleModels1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                [
                  {
                    "code": 101,
                    "name_en": "Toyota",
                    "name_ar": "تويوتا"
                  }
                ]
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = [
            VehicleLookupItem(
                code: 101,
                nameEn: Nullable<String>.value("Toyota"),
                nameAr: Nullable<String>.value("تويوتا")
            )
        ]
        let response = try await client.vehicleLookups.listVehicleModels(
            makerCode: 101,
            q: "Toyota",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func listVehicleBodyTypes1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                [
                  {
                    "code": 101,
                    "name_en": "Toyota",
                    "name_ar": "تويوتا"
                  }
                ]
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = [
            VehicleLookupItem(
                code: 101,
                nameEn: Nullable<String>.value("Toyota"),
                nameAr: Nullable<String>.value("تويوتا")
            )
        ]
        let response = try await client.vehicleLookups.listVehicleBodyTypes(
            q: "Toyota",
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}