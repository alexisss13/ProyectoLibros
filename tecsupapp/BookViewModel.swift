// BookViewModel.swift
import Foundation
import FirebaseFirestore // Camión de Firestore

class BookViewModel: ObservableObject {
    
    @Published var books = [Book]()
    private var db = Firestore.firestore()
    
    init() {
        fetchBooks()
    }
    
    func fetchBooks() {
        // ... (El Listener sigue igual) ...
        db.collection("libros").addSnapshotListener { (querySnapshot, error) in
            
            guard let documents = querySnapshot?.documents else {
                print("No hay documentos en 'libros': \(error?.localizedDescription ?? "")")
                return
            }
            
            // 💡 NUEVA LÓGICA: Mapeo de datos manual
            self.books = documents.compactMap { queryDocumentSnapshot -> Book? in
                let data = queryDocumentSnapshot.data()
                
                // Mapeo manual con validación de tipo
                let newBook = Book(
                    // 1. Asignamos el ID del documento
                    id: queryDocumentSnapshot.documentID,
                    // 2. Leemos los campos del diccionario. Usamos ?? para manejar si faltan datos
                    imageName: data["imageName"] as? String ?? "portada_default",
                    author: data["author"] as? String ?? "Autor Desconocido",
                    title: data["title"] as? String ?? "Título sin nombre",
                    description: data["description"] as? String ?? "",
                    genre: data["genre"] as? String ?? "General"
                )
                return newBook
            }
            print("✅ Libros cargados con éxito: \(self.books.count)")
        }
    }
}
