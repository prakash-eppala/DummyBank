import SwiftUI

struct AccountDetailsView: View {
    let account: Account
    let holderName: String

    var body: some View {
        List {
            Section {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Available balance")
                        .foregroundStyle(.secondary)
                    Text(account.formattedBalance)
                        .font(.largeTitle.bold().monospacedDigit())
                }
                .padding(.vertical, 8)
                .accessibilityElement(children: .combine)
            }
            Section("Details") {
                LabeledContent("Account holder", value: holderName)
                LabeledContent("Account type", value: account.kind.title)
                LabeledContent("Account number", value: account.maskedNumber)
                    .accessibilityElement(children: .ignore)
                    .accessibilityLabel("Account number \(account.spokenNumber)")
                LabeledContent("Currency", value: account.currencyCode)
            }
        }
        .navigationTitle(account.kind.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}
