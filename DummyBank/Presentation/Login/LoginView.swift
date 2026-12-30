import SwiftUI

struct LoginView: View {
    private enum Field {
        case username
        case password
    }

    @State private var viewModel: LoginViewModel
    @FocusState private var focusedField: Field?

    init(viewModel: LoginViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 32) {
                header
                form
            }
            .padding(24)
            .frame(maxWidth: 480)
            .frame(maxWidth: .infinity)
        }
        .scrollDismissesKeyboard(.interactively)
        .background(Color(.systemGroupedBackground))
        .onChange(of: viewModel.errorMessage) { _, message in
            guard let message else { return }
            AccessibilityNotification.Announcement(message).post()
        }
    }

    private var header: some View {
        VStack(spacing: 12) {
            BankLogo()
            Text("Dummy Bank")
                .font(.title.bold())
                .accessibilityAddTraits(.isHeader)
            Text("Log in to see your accounts")
                .foregroundStyle(.secondary)
        }
        .padding(.top, 40)
    }

    private var form: some View {
        VStack(alignment: .leading, spacing: 16) {
            LabeledField(title: "Username") {
                TextField("Username", text: $viewModel.username)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .focused($focusedField, equals: .username)
                    .submitLabel(.next)
                    .onSubmit { focusedField = .password }
                    .accessibilityIdentifier("login.username")
            }

            LabeledField(title: "Password") {
                SecureField("Password", text: $viewModel.password)
                    .focused($focusedField, equals: .password)
                    .submitLabel(.go)
                    .onSubmit(login)
                    .accessibilityIdentifier("login.password")
            }

            if let message = viewModel.errorMessage {
                Label(message, systemImage: "exclamationmark.circle.fill")
                    .font(.subheadline)
                    .foregroundStyle(.red)
                    .accessibilityIdentifier("login.error")
            }

            Button(action: login) {
                Text("Log In")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
            .disabled(viewModel.isLoggingIn)
            .accessibilityIdentifier("login.submit")
        }
    }

    private func login() {
        focusedField = nil
        Task { await viewModel.login() }
    }
}
