import SwiftUI

struct BankLogo: View {
    var body: some View {
        Image(systemName: "building.columns.fill")
            .font(.system(size: 64))
            .foregroundStyle(.tint)
            .accessibilityHidden(true)
    }
}
