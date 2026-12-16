import Foundation

/// Normalised cover category, and the field to filter and group on. `Comprehensive` covers the customer's own vehicle as well as third parties, `TPL` is third-party liability only, and `TPL +` covers every enhanced third-party product regardless of what the provider calls it.
public enum CompanyQuoteType: String, Codable, Hashable, CaseIterable, Sendable {
    case tpl = "TPL"
    case comprehensive = "Comprehensive"
}