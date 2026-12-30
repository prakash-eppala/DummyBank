import Foundation

extension Account.Kind {
    var title: String {
        switch self {
        case .current: "Current Account"
        case .savings: "Savings Account"
        case .creditCard: "Credit Card"
        }
    }

    var iconName: String {
        switch self {
        case .current: "building.columns"
        case .savings: "banknote"
        case .creditCard: "creditcard"
        }
    }
}

extension Account {
    var formattedBalance: String {
        availableBalance.formatted(.currency(code: currencyCode).locale(Locale(identifier: "en_GB")))
    }

    var spokenNumber: String {
        "ending in " + lastFourDigits.map(String.init).joined(separator: " ")
    }
}
