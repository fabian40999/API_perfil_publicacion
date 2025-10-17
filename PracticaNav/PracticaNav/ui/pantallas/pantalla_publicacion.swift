//
//  pantalla_publicacion.swift
//  PracticaNav
//
//  Created by alumno on 10/10/25.
//

import SwiftUI

struct PantallaPublicacion: View {
    @Environment(ControladorGeneral.self) var controlador
    var publicacion_actual: Publicacion
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 25) {

                Text(publicacion_actual.title)
                    .font(.system(size: 24, weight: .bold))
                    .foregroundStyle(.primary)

                Text(publicacion_actual.body)
                    .font(.system(size: 18))
                    .foregroundStyle(.secondary)
                    .padding(.bottom, 10)
                if let usuario = controlador.obtener_usuario_por_id(publicacion_actual.userId) {
                    NavigationLink {
                        PantallaPerfil(usuario: usuario)
                    } label: {
                        HStack(spacing: 10) {
                            Image(systemName: "person.crop.circle.fill")
                                .resizable()
                                .frame(width: 40, height: 40)
                                .foregroundStyle(.indigo)
                            
                            VStack(alignment: .leading) {
                                Text(usuario.name)
                                    .font(.system(size: 17, weight: .semibold))
                                Text("@\(usuario.username)")
                                    .font(.system(size: 14))
                                    .foregroundStyle(.gray)
                            }
                            Spacer()
                            Image(systemName: "chevron.right")
                                .foregroundStyle(.gray)
                        }
                        .padding()
                        .background(
                            RoundedRectangle(cornerRadius: 16)
                                .fill(Color.cyan.opacity(0.15))
                                .shadow(color: .gray.opacity(0.2), radius: 5, x: 0, y: 4)
                        )
                    }
                } else {
                    Text("Usuario desconocido")
                        .font(.subheadline)
                        .foregroundStyle(.gray)
                }
                
                Divider()
                    .padding(.vertical, 10)
                
                Text("Comentarios")
                    .font(.system(size: 20, weight: .semibold))
                
                if controlador.comentarios.isEmpty {
                    ProgressView("Cargando comentarios...")
                        .padding(.vertical, 20)
                } else {
                    ForEach(controlador.comentarios.prefix(5)) { comentario in
                        VStack(alignment: .leading, spacing: 8) {
                            Text(comentario.name)
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundStyle(.blue)
                            
                            Text(comentario.body)
                                .font(.system(size: 16))
                                .foregroundStyle(.secondary)
                            
                            Divider()
                        }
                        .padding(.vertical, 5)
                    }
                }
            }
            .padding()
        }
        .background(
            LinearGradient(colors: [.white, .cyan.opacity(0.1)], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
        )
        .navigationTitle("Publicación")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            controlador.publicacion_seleccionada(publicacion_actual.id)
        }
    }
}

#Preview {
    PantallaPublicacion(
        publicacion_actual: Publicacion(userId: 1, id: 1, title: "Título de ejemplo", body: "Contenido de la publicación")
    )
    .environment(ControladorGeneral())
}
