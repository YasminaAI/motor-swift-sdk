import Foundation

extension Requests {
    public struct PostEmbedSessionsIdPhotosRequest {
        /// Photo of the front of the vehicle. JPG or PNG, up to 3 MB.
        public let front: FormFile
        /// Photo of the rear of the vehicle. JPG or PNG, up to 3 MB.
        public let back: FormFile
        /// Photo of the right-hand side of the vehicle. JPG or PNG, up to 3 MB.
        public let right: FormFile
        /// Photo of the left-hand side of the vehicle. JPG or PNG, up to 3 MB.
        public let left: FormFile
        /// Photo of the chassis (VIN) number. JPG or PNG, up to 3 MB.
        public let chassis: FormFile

        public init(
            front: FormFile,
            back: FormFile,
            right: FormFile,
            left: FormFile,
            chassis: FormFile
        ) {
            self.front = front
            self.back = back
            self.right = right
            self.left = left
            self.chassis = chassis
        }
    }
}

extension Requests.PostEmbedSessionsIdPhotosRequest: MultipartFormDataConvertible {
    var multipartFormFields: [MultipartFormField] {
        [
            .file(front, fieldName: "front"),
            .file(back, fieldName: "back"),
            .file(right, fieldName: "right"),
            .file(left, fieldName: "left"),
            .file(chassis, fieldName: "chassis")
        ]
    }
}