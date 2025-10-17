//
//  pantalla_noticia_en_singular.swift
//  PracticaNav
//
//  Created by alumno on 10/1/25.
//

import SwiftUI

struct PantallaNota: View {
    @State var noticia: Noticia
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text(noticia.titular)
                    .font(.system(size: 26, weight: .bold))
                    .foregroundStyle(.indigo)
                
                Image(noticia.imagen)
                    .resizable()
                    .scaledToFit()
                    .cornerRadius(12)
                    .shadow(radius: 5)
                    .padding(.horizontal)
                
                Text(noticia.cuerpo)
                    .font(.system(size: 18))
                    .foregroundStyle(.primary)
                    .padding(.horizontal)
            }
            .padding(.top)
        }
        .background(LinearGradient(colors: [.cyan.opacity(0.15), .white], startPoint: .top, endPoint: .bottom))
        .ignoresSafeArea()
        .navigationTitle("Detalle de Noticia")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    PantallaNota(noticia: noticias[0])
}

