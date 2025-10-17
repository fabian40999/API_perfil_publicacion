//
//  pantalla_galeria.swift
//  PracticaNav
//
//  Created by alumno on 10/1/25.
//

import SwiftUI

struct PantallaGaleria: View {
    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(colors: [.indigo.opacity(0.2), .cyan.opacity(0.3)], startPoint: .topLeading, endPoint: .bottomTrailing)
                    .ignoresSafeArea()
                
                VStack(spacing: 25) {
                    Text("Galería de Noticias")
                        .font(.system(size: 30, weight: .bold))
                        .foregroundStyle(.black)
                        .shadow(radius: 4)
                    
                    Image(systemName: "photo.stack.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 140)
                        .foregroundStyle(.white.opacity(0.9))
                        .shadow(radius: 5)
                    
                    Text("Aquí podrás explorar imágenes relacionadas con las noticias.")
                        .font(.headline)
                        .multilineTextAlignment(.center)
                        .foregroundStyle(.black.opacity(0.9))
                        .padding(.horizontal)
                    
                    NavigationLink {
                        PantallaInicio()
                    } label: {
                        Text("Volver al Inicio")
                            .font(.headline)
                            .foregroundStyle(.white)
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(Color.indigo)
                            .cornerRadius(12)
                            .shadow(radius: 4)
                            .padding(.horizontal, 40)
                    }
                }
            }
        }
    }
}

#Preview {
    PantallaGaleria()
}
