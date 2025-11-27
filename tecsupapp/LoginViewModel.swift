//
//  LoginViewModel.swift
//  tecsupapp
//
//  Created by Alumno Tecsup on 6/11/25.
//

import Foundation

class LoginViewModel: ObservableObject {
    
    @Published var email = ""
    @Published var password = ""
    @Published var isAuthenticated = false
    @Published var showAlert = false
    
    func login() {
        if email == "jorge@gmail.com" && password == "123456" {
            isAuthenticated = true
        } else {
            showAlert = true
        }
    }
    
}
