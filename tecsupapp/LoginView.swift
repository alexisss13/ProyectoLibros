// LoginView.swift
import SwiftUI

struct LoginView: View {
    @EnvironmentObject var authManager: AuthManager
    
    @State private var email = ""
    @State private var password = ""
    
    var body: some View {
        ZStack {
            // Fondo con gradiente profesional
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(red: 0.05, green: 0.08, blue: 0.13),
                    Color(red: 0.08, green: 0.12, blue: 0.18)
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing: 0) {
                Spacer()
                
                // Header minimalista
                VStack(spacing: 12) {
                    Image(systemName: "books.vertical.fill")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 60, height: 60)
                        .foregroundStyle(
                            LinearGradient(
                                colors: [Color(red: 0.3, green: 0.5, blue: 0.9), Color(red: 0.2, green: 0.4, blue: 0.8)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                    
                    Text("TECSUP")
                        .font(.system(size: 32, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                        .tracking(3)
                    
                    Text("Sistema de Gestión Bibliotecaria")
                        .font(.system(size: 13, weight: .medium))
                        .foregroundColor(.white.opacity(0.6))
                        .tracking(1)
                }
                .padding(.bottom, 50)
                
                // Formulario
                VStack(spacing: 16) {
                    // Campo Email
                    VStack(alignment: .leading, spacing: 8) {
                        Text("CORREO INSTITUCIONAL")
                            .font(.system(size: 11, weight: .semibold))
                            .foregroundColor(.white.opacity(0.7))
                            .tracking(1)
                        
                        HStack(spacing: 12) {
                            Image(systemName: "envelope.fill")
                                .foregroundColor(.white.opacity(0.5))
                                .frame(width: 20)
                            
                            TextField("", text: $email)
                                .foregroundColor(.white)
                                .keyboardType(.emailAddress)
                                .autocapitalization(.none)
                                .accentColor(Color(red: 0.3, green: 0.5, blue: 0.9))
                                .placeholder(when: email.isEmpty) {
                                    Text("usuario@tecsup.edu.pe")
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
                    
                    // Campo Password
                    VStack(alignment: .leading, spacing: 8) {
                        Text("CONTRASEÑA")
                            .font(.system(size: 11, weight: .semibold))
                            .foregroundColor(.white.opacity(0.7))
                            .tracking(1)
                        
                        HStack(spacing: 12) {
                            Image(systemName: "lock.fill")
                                .foregroundColor(.white.opacity(0.5))
                                .frame(width: 20)
                            
                            SecureField("", text: $password)
                                .foregroundColor(.white)
                                .placeholder(when: password.isEmpty) {
                                    Text("••••••••")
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
                .padding(.horizontal, 32)
                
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
                    .padding(.horizontal, 32)
                    .padding(.top, 16)
                }
                
                // Botones
                VStack(spacing: 16) {
                    // Botón principal
                    Button(action: {
                        authManager.login(email: email, pass: password)
                    }) {
                        Text("INICIAR SESIÓN")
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
                    
                    // Botón registro
                    NavigationLink {
                        RegisterView()
                    } label: {
                        HStack(spacing: 6) {
                            Text("¿No tienes cuenta?")
                                .font(.system(size: 14, weight: .regular))
                                .foregroundColor(.white.opacity(0.7))
                            
                            Text("Regístrate")
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundColor(Color(red: 0.3, green: 0.5, blue: 0.9))
                        }
                        .padding(.vertical, 14)
                    }
                    .buttonStyle(.plain)
                }
                .padding(.horizontal, 32)
                .padding(.top, 32)
                
                Spacer()
                
                // Footer
                Text("© 2025 TECSUP. Todos los derechos reservados.")
                    .font(.system(size: 11))
                    .foregroundColor(.white.opacity(0.4))
                    .padding(.bottom, 20)
            }
        }
        .preferredColorScheme(.dark)
    }
}

// Extension para placeholder personalizado
extension View {
    func placeholder<Content: View>(
        when shouldShow: Bool,
        alignment: Alignment = .leading,
        @ViewBuilder placeholder: () -> Content) -> some View {
        
        ZStack(alignment: alignment) {
            placeholder().opacity(shouldShow ? 1 : 0)
            self
        }
    }
}
