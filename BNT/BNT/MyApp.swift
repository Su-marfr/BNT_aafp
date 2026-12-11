import SwiftUI

@main struct MyApp: App {
    @State private var authService = AuthService()
    
    var body: some Scene {
        WindowGroup {
            Group {
                if authService.isLoggedIn {
                    TabBarView()
                } else {
                    LoginView()
                }
            }
            .environment(authService)
        }
    }
}
