//
//  pantallas_perfil.swift
//  PracticaNav
//
//  Created by alumno on 16/10/25.
//

import SwiftUI

struct PantallaPerfil: View {
    var usuario: Usuario
    
    var body: some View {
        ScrollView {
            VStack(spacing: 25) {
                ZStack {
                    Circle()
                        .fill(LinearGradient(colors: [.cyan, .indigo], startPoint: .topLeading, endPoint: .bottomTrailing))
                        .frame(width: 120, height: 120)
                        .shadow(radius: 10)
                    
                    Image(systemName: "person.fill")
                        .resizable()
                        .scaledToFit()
                        .foregroundStyle(.white)
                        .frame(width: 60, height: 60)
                }
                .padding(.top, 30)
                
                
                VStack(spacing: 6) {
                    Text(usuario.name)
                        .font(.system(size: 28, weight: .bold))
                        .foregroundStyle(.primary)
                    
                    Text("@\(usuario.username)")
                        .font(.system(size: 18))
                        .foregroundStyle(.gray)
                }
                
                Divider()
                    .padding(.horizontal, 40)
                
              
                VStack(alignment: .leading, spacing: 12) {
                    
                    HStack {
                        Image(systemName: "person.text.rectangle")
                            .foregroundStyle(.indigo)
                        Text("ID de usuario: \(usuario.id)")
                    }
                    
                    HStack {
                        Image(systemName: "envelope.fill")
                            .foregroundStyle(.indigo)
                        Text(usuario.email)
                    }
                    
                    
                }
                .font(.system(size: 17))
                .padding(.horizontal, 25)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.vertical, 10)
                .background(
                    RoundedRectangle(cornerRadius: 16)
                        .fill(Color.cyan.opacity(0.1))
                        .shadow(color: .gray.opacity(0.2), radius: 5, x: 0, y: 4)
                )
                .padding(.horizontal)
                
                Spacer()
            }
            .padding(.bottom, 40)
        }
        .background(
            LinearGradient(colors: [.white, .cyan.opacity(0.15)], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
        )
        //.navigationTitle("Perfil del Usuario")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    PantallaPerfil(usuario: Usuario(id: 1, name: "Juan López", username: "juanitoXD", email: "juanito@correo.com", phone: "123-456", website: "juan.com"))
}
