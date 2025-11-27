//
//  BookDetailView.swift
//  tecsupapp
//
//  Created by Alumno Tecsup on 27/11/25.
//

import SwiftUI

// ============================================
// BookDetailView.swift
// ============================================

struct BookDetailView: View {
    let book: Book
    
    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                // Header con imagen
                ZStack(alignment: .bottom) {
                    // Fondo con gradiente
                    LinearGradient(
                        gradient: Gradient(colors: [
                            Color(red: 0.05, green: 0.08, blue: 0.13),
                            Color(red: 0.08, green: 0.12, blue: 0.18)
                        ]),
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                    .frame(height: 320)
                    
                    // Imagen del libro
                    Image(book.imageName)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(height: 280)
                        .cornerRadius(12)
                        .shadow(color: .black.opacity(0.3), radius: 20, x: 0, y: 10)
                        .padding(.bottom, 20)
                }
                
                // Contenido
                VStack(alignment: .leading, spacing: 20) {
                    // Título y autor
                    VStack(alignment: .leading, spacing: 8) {
                        Text(book.title)
                            .font(.system(size: 26, weight: .bold, design: .rounded))
                            .foregroundColor(Color(red: 0.15, green: 0.15, blue: 0.2))
                        
                        Text("Por \(book.author)")
                            .font(.system(size: 16, weight: .medium))
                            .foregroundColor(Color(red: 0.4, green: 0.4, blue: 0.45))
                    }
                    
                    // Género
                    HStack(spacing: 8) {
                        Image(systemName: "tag.fill")
                            .font(.system(size: 14))
                            .foregroundColor(Color(red: 0.3, green: 0.5, blue: 0.9))
                        
                        Text(book.genre)
                            .font(.system(size: 15, weight: .semibold))
                            .foregroundColor(Color(red: 0.3, green: 0.5, blue: 0.9))
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .background(Color(red: 0.3, green: 0.5, blue: 0.9).opacity(0.1))
                    .cornerRadius(20)
                    
                    // Descripción
                    if !book.description.isEmpty {
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Descripción")
                                .font(.system(size: 18, weight: .bold))
                                .foregroundColor(Color(red: 0.15, green: 0.15, blue: 0.2))
                            
                            Text(book.description)
                                .font(.system(size: 15, weight: .regular))
                                .foregroundColor(Color(red: 0.3, green: 0.3, blue: 0.35))
                                .lineSpacing(6)
                        }
                        .padding(.top, 8)
                    }
                    
                    // Botones de acción
                    VStack(spacing: 12) {
                        Button(action: {
                            // Acción de reservar
                        }) {
                            HStack {
                                Image(systemName: "book.fill")
                                    .font(.system(size: 16))
                                Text("RESERVAR LIBRO")
                                    .font(.system(size: 15, weight: .semibold))
                                    .tracking(0.5)
                            }
                            .foregroundColor(.white)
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
                        
                        Button(action: {
                            // Acción de añadir a favoritos
                        }) {
                            HStack {
                                Image(systemName: "heart")
                                    .font(.system(size: 16))
                                Text("Añadir a Favoritos")
                                    .font(.system(size: 15, weight: .medium))
                            }
                            .foregroundColor(Color(red: 0.3, green: 0.5, blue: 0.9))
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                            .background(Color.white)
                            .cornerRadius(12)
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(Color(red: 0.3, green: 0.5, blue: 0.9), lineWidth: 2)
                            )
                        }
                    }
                    .padding(.top, 20)
                }
                .padding(24)
                .background(Color(red: 0.96, green: 0.96, blue: 0.97))
            }
        }
        .background(Color(red: 0.96, green: 0.96, blue: 0.97))
        .navigationBarTitleDisplayMode(.inline)
        .ignoresSafeArea(edges: .top)
    }
}



#Preview {
    BookListView()
        .environmentObject(AuthManager())
}
