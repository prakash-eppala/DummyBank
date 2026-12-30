import SwiftUI

struct PaymentsView: View {
    var body: some View {
        NavigationStack {
            ContentUnavailableView(
                "Payments are on the way",
                systemImage: "arrow.left.arrow.right",
                description: Text("You'll be able to send money and pay bills here.")
            )
            .navigationTitle("Payments")
        }
    }
}
