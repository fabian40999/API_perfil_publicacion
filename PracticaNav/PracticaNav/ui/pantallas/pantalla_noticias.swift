//
//  pantalla_noticias.swift
//  PracticaNav
//
//  Created by alumno on 10/1/25.
//

import SwiftUI

struct PantallaNoticias: View {
    @Environment(ControladorGeneral.self) var controlador
    @State var lista_noticias = noticias
    
    var body: some View {
        ZStack {
            //Fondo
            LinearGradient(colors: [.white, .purple.opacity(0.8)],
                           startPoint: .center,
                           endPoint: .bottom)
            .ignoresSafeArea()
            
            if controlador.publicaciones.isEmpty {
                VStack {
                    ProgressView("Descargando los datos, espera un poco...")
                        .padding()
                    Text("Un poquito más...")
                        .foregroundStyle(.gray)
                }
            } else {
                NavigationStack {
                    ScrollView {
                        LazyVStack(spacing: 15) {
                            ForEach(controlador.publicaciones) { publicacion in
                                NavigationLink {
                                    PantallaPublicacion(publicacion_actual: publicacion)
                                } label: {
                                    VStack(alignment: .leading, spacing: 15) {
                                        Text(publicacion.title)
                                            .font(.headline)
                                            .foregroundStyle(.primary)
                                            //.fill(Color.white)
                                        Text(publicacion.body)
                                            .font(.subheadline)
                                            //.foregroundStyle(.secondary)
                                            .lineLimit(2)
                                    }
                                    .padding()
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .background(
                                        RoundedRectangle(cornerRadius: 12)
                                            .fill(Color.cyan.opacity(0.8))
                                            .shadow(color: .black.opacity(1), radius: 4, x: 0, y: 3)
                                    )
                                    .padding(.horizontal, 10)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                        .padding(.top, 10)
                    }
                    .navigationTitle("Noticias... Interesantes")
                }
            }
        }
    }
}

#Preview {
    PantallaNoticias()
        .environment(ControladorGeneral())
}


