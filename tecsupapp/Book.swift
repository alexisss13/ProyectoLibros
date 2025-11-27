// Book.swift
import Foundation
// ¡Ya no necesitamos Codable ni el import!

struct Book: Identifiable {
    // 1. Convertimos 'id' a String mutable para asignarle el ID de Firestore después.
    var id: String?
    let imageName: String
    let author: String
    let title: String
    let description: String
    let genre: String
}
