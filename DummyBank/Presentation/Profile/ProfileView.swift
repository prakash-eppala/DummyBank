import SwiftUI

struct ProfileView: View {
    let viewModel: AccountOverviewViewModel
    let onLogout: () -> Void

    var body: some View {
        NavigationStack {
            LoadStateView(state: viewModel.state, retry: viewModel.load) { overview in
                details(overview.customer)
            }
            .navigationTitle("Profile")
            .toolbar {
                Button("Log Out", action: onLogout)
            }
        }
    }

    private func details(_ customer: Customer) -> some View {
        List {
            Section("Personal details") {
                LabeledContent("Name", value: customer.name)
                LabeledContent("Username", value: customer.username)
                LabeledContent("Email", value: customer.email)
            }
        }
    }
}
