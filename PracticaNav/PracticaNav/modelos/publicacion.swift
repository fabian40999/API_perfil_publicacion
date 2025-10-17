//
//  publicacion.swift
//  PracticaNav
//
//  Created by alumno on 10/10/25.
//

struct Publicacion: Identifiable, Codable {
    let userId: Int
    let id: Int
    let title: String
    let body: String
}
