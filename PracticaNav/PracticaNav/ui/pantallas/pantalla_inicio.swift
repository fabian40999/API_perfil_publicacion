//
//  pantalla_inicio.swift
//  PracticaNav
//
//  Created by alumno on 10/1/25.
//

import SwiftUI

struct PantallaInicio: View {
    var body: some View {
        NavigationStack {
            ZStack {

                LinearGradient(colors: [.cyan.opacity(0.2), .indigo.opacity(0.3)],
                               startPoint: .topLeading,
                               endPoint: .bottomTrailing)
                .ignoresSafeArea()
                
                VStack(spacing: 25) {
                    Text("Noticias FM")
                        .font(.system(size: 36, weight: .bold))
                        .foregroundStyle(.black)
                        .shadow(radius: 5)
                    
                    Text("Las noticias más chidas y con mucho estilo")
                        .font(.headline)
                        .foregroundStyle(.black)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 30)
                    
                    NavigationLink {
                        PantallaNoticias()
                    } label: {
                        Text("Ir a Noticias")
                            .font(.headline)
                            .foregroundStyle(.white)
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(Color.cyan)
                            .cornerRadius(12)
                            .shadow(radius: 5)
                            .padding(.horizontal, 40)
                    }
                }
            }
        }
    }
}

#Preview {
    PantallaInicio()
        .environment(ControladorGeneral())
}


