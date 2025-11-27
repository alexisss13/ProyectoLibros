// ContentView.swift (CORREGIDO)

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var authManager: AuthManager

    var body: some View {
        // 💡 CORRECCIÓN: Agregamos el NavigationStack aquí.
        // Esto le da a LoginView la "pared" para que el NavigationLink funcione.
        NavigationStack {
            if authManager.user != nil {
                // El usuario está logueado
                BookListView()
            } else {
                // Ahora LoginView tiene acceso al stack para ir a RegisterView
                LoginView()
            }
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(AuthManager())
}
