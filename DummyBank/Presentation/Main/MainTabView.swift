import SwiftUI

struct MainTabView: View {
    @State private var viewModel: AccountOverviewViewModel
    private let onLogout: () -> Void

    init(viewModel: AccountOverviewViewModel, onLogout: @escaping () -> Void) {
        _viewModel = State(initialValue: viewModel)
        self.onLogout = onLogout
    }

    var body: some View {
        TabView {
            HomeView(viewModel: viewModel)
                .tabItem { Label("Home", systemImage: "house") }
            PaymentsView()
                .tabItem { Label("Payments", systemImage: "arrow.left.arrow.right") }
            CardsView()
                .tabItem { Label("Cards", systemImage: "creditcard") }
            ProfileView(viewModel: viewModel, onLogout: onLogout)
                .tabItem { Label("Profile", systemImage: "person") }
        }
        .task { await viewModel.loadIfNeeded() }
    }
}
