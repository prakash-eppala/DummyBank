import SwiftUI

struct CustomerHeader: View {
    let customer: Customer

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("Welcome back,")
                .foregroundStyle(.secondary)
            Text(customer.name)
                .font(.title2.bold())
            Text("@\(customer.username)")
                .font(.subheadline)
            Text(verbatim: customer.email)
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .padding(.vertical, 4)
        .accessibilityElement(children: .combine)
    }
}
