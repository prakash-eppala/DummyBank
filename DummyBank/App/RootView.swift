import SwiftUI

struct RootView: View {
    let container: AppContainer

    @State private var isReady = false

    var body: some View {
        ZStack {
            if !isReady {
                SplashView()
                    .transition(.opacity)
            } else if container.sessionStore.isLoggedIn {
                MainTabView(
                    viewModel: container.makeAccountOverviewViewModel(),
                    onLogout: container.sessionStore.end
                )
                .transition(.opacity)
            } else {
                LoginView(viewModel: container.makeLoginViewModel())
                    .transition(.opacity)
            }
        }
        .animation(.easeInOut, value: isReady)
        .animation(.easeInOut, value: container.sessionStore.isLoggedIn)
        .onAppear { isReady = true }
    }
}
