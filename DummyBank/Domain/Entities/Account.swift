import Foundation

struct Account: Identifiable, Hashable, Sendable {
    enum Kind: Sendable {
        case current
        case savings
        case creditCard
    }

    let id: String
    let kind: Kind
    let lastFourDigits: String
    let availableBalance: Decimal
    let currencyCode: String

    var maskedNumber: String {
        "**** \(lastFourDigits)"
    }
}
