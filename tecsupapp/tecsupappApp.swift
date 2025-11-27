import SwiftUI
import FirebaseCore

// 2. Crea el adaptador del AppDelegate
class AppDelegate: NSObject, UIApplicationDelegate {
  func application(_ application: UIApplication,
                   didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil) -> Bool {
    FirebaseApp.configure()
    return true
  }
}

@main
struct tecsupappApp: App {
    // 3. Conecta el adaptador
    @UIApplicationDelegateAdaptor(AppDelegate.self) var delegate
    
    // Vamos a crear un objeto de estado para saber si el usuario está logueado
    @StateObject var authManager = AuthManager()

    var body: some Scene {
        WindowGroup {
            // Inyectamos el manager para que toda la app lo vea
            ContentView()
                .environmentObject(authManager)
        }
    }
}
