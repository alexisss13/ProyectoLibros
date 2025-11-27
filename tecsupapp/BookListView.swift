import SwiftUI
// ============================================
// BookListView.swift
// ============================================

struct BookListView: View {
    @EnvironmentObject var authManager: AuthManager
    @StateObject private var viewModel = BookViewModel()
    @State private var searchText = ""
    
    var filteredBooks: [Book] {
        if searchText.isEmpty {
            return viewModel.books
        } else {
            return viewModel.books.filter { book in
                book.title.localizedCaseInsensitiveContains(searchText)
            }
        }
    }
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                    // Barra de búsqueda personalizada arriba
                    HStack(spacing: 12) {
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(.gray)
                            .font(.system(size: 16))
                        
                        TextField("Buscar libros...", text: $searchText)
                            .foregroundColor(Color(red: 0.15, green: 0.15, blue: 0.2))
                            .autocapitalization(.none)
                    }
                    .padding(12)
                    .background(Color.white)
                    .cornerRadius(12)
                    .shadow(color: .black.opacity(0.05), radius: 5, x: 0, y: 2)
                    .padding(.horizontal, 16)
                    .padding(.top, 8)
                    .padding(.bottom, 12)
                    
                    // Lista de libros
                    List(filteredBooks) { book in
                        NavigationLink(destination: BookDetailView(book: book)) {
                            HStack(spacing: 14) {
                                // Imagen del libro con sombra
                                Image(book.imageName)
                                    .resizable()
                                    .aspectRatio(contentMode: .fill)
                                    .frame(width: 55, height: 75)
                                    .cornerRadius(8)
                                    .shadow(color: .black.opacity(0.15), radius: 6, x: 0, y: 3)
                                
                                // Información del libro
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(book.title)
                                        .font(.system(size: 16, weight: .semibold))
                                        .foregroundColor(Color(red: 0.15, green: 0.15, blue: 0.2))
                                        .lineLimit(2)
                                    
                                    Text(book.author)
                                        .font(.system(size: 14, weight: .medium))
                                        .foregroundColor(Color(red: 0.4, green: 0.4, blue: 0.45))
                                    
                                    HStack(spacing: 4) {
                                        Image(systemName: "tag.fill")
                                            .font(.system(size: 10))
                                            .foregroundColor(Color(red: 0.3, green: 0.5, blue: 0.9))
                                        
                                        Text(book.genre)
                                            .font(.system(size: 12, weight: .medium))
                                            .foregroundColor(Color(red: 0.3, green: 0.5, blue: 0.9))
                                    }
                                    .padding(.top, 2)
                                }
                                
                                Spacer()
                            }
                            .padding(.vertical, 8)
                        }
                        .listRowBackground(Color.white)
                        .listRowSeparator(.hidden)
                        .listRowInsets(EdgeInsets(top: 6, leading: 16, bottom: 6, trailing: 16))
                    }
                    .listStyle(.plain)
                    .scrollContentBackground(.hidden)
                }
            }
            .background(Color(red: 0.96, green: 0.96, blue: 0.97))
            .navigationTitle("Biblioteca")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        authManager.cerrarSesion()
                    } label: {
                        HStack(spacing: 6) {
                            Image(systemName: "rectangle.portrait.and.arrow.right")
                                .font(.system(size: 16, weight: .medium))
                            Text("Salir")
                                .font(.system(size: 14, weight: .medium))
                        }
                        .foregroundColor(Color(red: 0.9, green: 0.3, blue: 0.3))
                    }
                }
            }
        }
    }

