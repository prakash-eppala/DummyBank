import SwiftUI

struct SplashView: View {
    var body: some View {
        ZStack {
            Color(.launchBackground)
            VStack(spacing: 16) {
                BankLogo()
                Text("Dummy Bank")
                    .font(.system(size: 34, weight: .bold))
            }
        }
        .ignoresSafeArea()
    }
}
