import SwiftUI

struct AccountRow: View {
    let account: Account

    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: account.kind.iconName)
                .font(.title3)
                .foregroundStyle(.tint)
                .frame(width: 32)

            VStack(alignment: .leading, spacing: 4) {
                Text(account.kind.title)
                    .font(.headline)
                Text(verbatim: account.maskedNumber)
                    .font(.subheadline.monospacedDigit())
                    .foregroundStyle(.secondary)
                Text(account.formattedBalance)
                    .font(.title3.weight(.semibold).monospacedDigit())
                Text("Available balance")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.vertical, 6)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("\(account.kind.title), \(account.spokenNumber)")
        .accessibilityValue("Available balance \(account.formattedBalance)")
    }
}
