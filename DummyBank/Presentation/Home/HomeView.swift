import SwiftUI

struct HomeView: View {
    @Bindable var viewModel: AccountOverviewViewModel

    var body: some View {
        NavigationStack {
            LoadStateView(state: viewModel.state, retry: viewModel.load) { overview in
                accountSummary(overview)
            }
            .navigationTitle("Home")
        }
        .alert(
            "Couldn't refresh",
            isPresented: Binding(
                get: { viewModel.refreshError != nil },
                set: { if !$0 { viewModel.refreshError = nil } }
            ),
            presenting: viewModel.refreshError
        ) { _ in
            Button("OK", role: .cancel) {}
        } message: { message in
            Text(message)
        }
    }

    private func accountSummary(_ overview: AccountOverview) -> some View {
        List {
            Section {
                CustomerHeader(customer: overview.customer)
            }
            Section("Your accounts") {
                ForEach(overview.accounts) { account in
                    NavigationLink(value: account) {
                        AccountRow(account: account)
                    }
                }
            }
        }
        .refreshable { await viewModel.refresh() }
        .navigationDestination(for: Account.self) { account in
            AccountDetailsView(account: account, holderName: overview.customer.name)
        }
    }
}
