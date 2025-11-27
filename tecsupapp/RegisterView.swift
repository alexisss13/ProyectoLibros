// RegisterView.swift
import SwiftUI
// ============================================
// RegisterView.swift
// ============================================

struct RegisterView: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var authManager: AuthManager
    
    @State private var email = ""
    @State private var password = ""
    @State private var nombres = ""
    @State private var apellidos = ""
    @State private var dni = ""
    @State private var fechaNacimiento: Date = {
        let calendar = Calendar.current
        return calendar.date(byAdding: .year, value: -20, to: Date()) ?? Date()
    }()
    
    var body: some View {
        ZStack {
            // Fondo coherente con LoginView
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(red: 0.05, green: 0.08, blue: 0.13),
                    Color(red: 0.08, green: 0.12, blue: 0.18)
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 24) {
                    // Header
                    VStack(spacing: 8) {
                        Image(systemName: "person.badge.plus.fill")
                            .font(.system(size: 50))
                            .foregroundStyle(
                                LinearGradient(
                                    colors: [Color(red: 0.3, green: 0.5, blue: 0.9), Color(red: 0.2, green: 0.4, blue: 0.8)],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .padding(.top, 20)
                        
                        Text("Crear Cuenta")
                            .font(.system(size: 28, weight: .bold, design: .rounded))
                            .foregroundColor(.white)
                        
                        Text("Complete sus datos para registrarse")
                            .font(.system(size: 14))
                            .foregroundColor(.white.opacity(0.6))
                    }
                    .padding(.bottom, 10)
                    
                    // Formulario
                    VStack(spacing: 20) {
                        // Sección: Información Personal
                        VStack(alignment: .leading, spacing: 16) {
                            Text("INFORMACIÓN PERSONAL")
                                .font(.system(size: 12, weight: .bold))
                                .foregroundColor(.white.opacity(0.7))
                                .tracking(1.5)
                            
                            CustomTextField(icon: "person.fill", placeholder: "Nombres", text: $nombres)
                            CustomTextField(icon: "person.fill", placeholder: "Apellidos", text: $apellidos)
                            CustomTextField(icon: "creditcard.fill", placeholder: "DNI", text: $dni, keyboardType: .numberPad)
                            
                            // Date Picker personalizado
                            VStack(alignment: .leading, spacing: 8) {
                                HStack(spacing: 12) {
                                    Image(systemName: "calendar")
                                        .foregroundColor(.white.opacity(0.5))
                                        .frame(width: 20)
                                    
                                    DatePicker("Fecha de Nacimiento", selection: $fechaNacimiento, displayedComponents: .date)
                                        .labelsHidden()
                                        .accentColor(Color(red: 0.3, green: 0.5, blue: 0.9))
                                        .colorScheme(.dark)
                                }
                                .padding()
                                .background(Color.white.opacity(0.05))
                                .cornerRadius(12)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 12)
                                        .stroke(Color.white.opacity(0.1), lineWidth: 1)
                                )
                            }
                        }
                        
                        // Sección: Credenciales
                        VStack(alignment: .leading, spacing: 16) {
                            Text("CREDENCIALES DE ACCESO")
                                .font(.system(size: 12, weight: .bold))
                                .foregroundColor(.white.opacity(0.7))
                                .tracking(1.5)
                                .padding(.top, 8)
                            
                            CustomTextField(icon: "envelope.fill", placeholder: "Correo Electrónico", text: $email, keyboardType: .emailAddress)
                            CustomSecureField(icon: "lock.fill", placeholder: "Contraseña (mín. 6 caracteres)", text: $password)
                        }
                    }
                    .padding(.horizontal, 28)
                    
                    // Mensaje de error
                    if !authManager.errorMessage.isEmpty {
                        HStack(spacing: 8) {
                            Image(systemName: "exclamationmark.triangle.fill")
                                .font(.system(size: 12))
                            Text(authManager.errorMessage)
                                .font(.system(size: 13, weight: .medium))
                        }
                        .foregroundColor(Color(red: 1, green: 0.3, blue: 0.3))
                        .padding(12)
                        .frame(maxWidth: .infinity)
                        .background(Color(red: 1, green: 0.3, blue: 0.3).opacity(0.1))
                        .cornerRadius(10)
                        .padding(.horizontal, 28)
                    }
                    
                    // Botón de registro
                    Button(action: {
                        authManager.registro(
                            email: email,
                            pass: password,
                            nombres: nombres,
                            apellidos: apellidos,
                            dni: dni,
                            fechaNacimiento: fechaNacimiento
                        ){dismiss()}
                    }) {
                        Text("CREAR CUENTA")
                            .font(.system(size: 15, weight: .semibold))
                            .foregroundColor(.white)
                            .tracking(1)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 16)
                            .background(
                                LinearGradient(
                                    colors: [Color(red: 0.3, green: 0.5, blue: 0.9), Color(red: 0.2, green: 0.4, blue: 0.8)],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .cornerRadius(12)
                            .shadow(color: Color(red: 0.3, green: 0.5, blue: 0.9).opacity(0.3), radius: 15, x: 0, y: 8)
                    }
                    .padding(.horizontal, 28)
                    .padding(.top, 12)
                    
                    Spacer(minLength: 30)
                }
            }
        }
        .navigationBarTitleDisplayMode(.inline)
    }
}

// Componentes reutilizables
struct CustomTextField: View {
    let icon: String
    let placeholder: String
    @Binding var text: String
    var keyboardType: UIKeyboardType = .default
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .foregroundColor(.white.opacity(0.5))
                .frame(width: 20)
            
            TextField("", text: $text)
                .foregroundColor(.white)
                .keyboardType(keyboardType)
                .autocapitalization(keyboardType == .emailAddress ? .none : .words)
                .accentColor(Color(red: 0.3, green: 0.5, blue: 0.9))
                .placeholder(when: text.isEmpty) {
                    Text(placeholder)
                        .foregroundColor(.white.opacity(0.3))
                }
        }
        .padding()
        .background(Color.white.opacity(0.05))
        .cornerRadius(12)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.white.opacity(0.1), lineWidth: 1)
        )
    }
}

struct CustomSecureField: View {
    let icon: String
    let placeholder: String
    @Binding var text: String
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .foregroundColor(.white.opacity(0.5))
                .frame(width: 20)
            
            SecureField("", text: $text)
                .foregroundColor(.white)
                .placeholder(when: text.isEmpty) {
                    Text(placeholder)
                        .foregroundColor(.white.opacity(0.3))
                }
        }
        .padding()
        .background(Color.white.opacity(0.05))
        .cornerRadius(12)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.white.opacity(0.1), lineWidth: 1)
        )
    }
}
