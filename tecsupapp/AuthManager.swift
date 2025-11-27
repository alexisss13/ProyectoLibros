import Foundation
import FirebaseAuth
import FirebaseFirestore


class AuthManager: ObservableObject {
    @Published var user: User?
    @Published var errorMessage = ""
    
    init() {
        // Escucha si el usuario entra o sale
        Auth.auth().addStateDidChangeListener { auth, user in
            self.user = user
        }
    }
    
    func login(email: String, pass: String) {
        Auth.auth().signIn(withEmail: email, password: pass) { result, error in
            if let error = error {
                self.errorMessage = "Error: \(error.localizedDescription)"
            } else {
                self.errorMessage = ""
            }
        }
    }
    
    func registro(email: String, pass: String, nombres: String, apellidos: String, dni: String, fechaNacimiento: Date, onSuccess: @escaping () -> Void) {        // ... (Parte de Firebase Auth, queda igual) ...
        
        Auth.auth().createUser(withEmail: email, password: pass) { [weak self] result, error in
            guard let self = self else { return }
            
            // ... (Manejo de errores de Auth) ...
            
            guard let uid = result?.user.uid else { /* ... */ return }
            
            // NUEVA LÓGICA: Creamos un diccionario con los datos
            let userData: [String: Any] = [
                "nombres": nombres,
                "apellidos": apellidos,
                "dni": dni,
                // 💡 IMPORTANTE: Convertimos la Date de Swift a Timestamp de Firestore
                "fechaNacimiento": Timestamp(date: fechaNacimiento),
                "email": email
            ]
            
            // Guardar el Perfil en Firestore usando el UID como ID del Documento
            Firestore.firestore()
                .collection("usuarios")
                .document(uid)
                .setData(userData) { error in
                    if let error = error {
                        self.errorMessage = "Error al guardar perfil en Firestore: \(error.localizedDescription)"
                    } else {
                        print("✅ Usuario registrado exitosamente en Auth y Firestore.")
                        onSuccess()
                    }
                }
        }
    }
    func cerrarSesion() {
        try? Auth.auth().signOut()
    }
}
