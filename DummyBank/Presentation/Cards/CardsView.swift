import SwiftUI

struct CardsView: View {
    var body: some View {
        NavigationStack {
            ContentUnavailableView(
                "Cards are on the way",
                systemImage: "creditcard",
                description: Text("You'll be able to manage your cards here.")
            )
            .navigationTitle("Cards")
        }
    }
}
