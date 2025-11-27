// UserProfile.swift
import Foundation
// ¡Ya no necesitamos Codable ni el import de Swift!
// Necesitamos importar FirebaseFirestore para el tipo Timestamp
import FirebaseFirestore

struct UserProfile { // Sin Codable
    var id: String? // ID para referencia
    
    let nombres: String
    let apellidos: String
    let dni: String
    let fechaNacimiento: Date
    let email: String
}
