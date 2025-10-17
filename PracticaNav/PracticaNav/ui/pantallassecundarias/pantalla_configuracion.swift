//
//  pantalla_configuracion.swift
//  PracticaNav
//
//  Created by alumno on 10/1/25.
//

import SwiftUI

struct PantallaConfiguracion: View {
    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(colors: [.cyan.opacity(0.2), .white], startPoint: .topLeading, endPoint: .bottomTrailing)
                    .ignoresSafeArea()
                
                VStack(alignment: .leading, spacing: 25) {
                    Text("Configuración")
                        .font(.system(size: 32, weight: .bold))
                        .foregroundStyle(.indigo)
                        .padding(.bottom, 10)
                    
                    VStack(spacing: 15) {
                        HStack {
                            Image(systemName: "bell.fill")
                                .foregroundStyle(.indigo)
                            Text("Notificaciones")
                            Spacer()
                            Toggle("", isOn: .constant(true))
                        }
                        
                        HStack {
                            Image(systemName: "paintbrush.fill")
                                .foregroundStyle(.indigo)
                            Text("Modo oscuro")
                            Spacer()
                            Toggle("", isOn: .constant(false))
                        }
                        
                        HStack {
                            Image(systemName: "info.circle.fill")
                                .foregroundStyle(.indigo)
                            Text("Versión de la app: 1.0.0")
                            Spacer()
                        }
                    }
                    .padding()
                    .background(RoundedRectangle(cornerRadius: 16)
                        .fill(Color.white)
                        .shadow(color: .gray.opacity(0.2), radius: 5, x: 0, y: 4))
                    
                    Spacer()
                }
                .padding()
            }
        }
    }
}

#Preview {
    PantallaConfiguracion()
}

