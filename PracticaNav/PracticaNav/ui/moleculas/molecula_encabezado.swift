//
//  molecula_encabezado.swift
//  PracticaNav
//
//  Created by alumno on 10/1/25.
//

import SwiftUI
import SceneKit


struct Encabezado: View {
    var publicacion: Publicacion = Publicacion(
        userId: 1, id: 1, title: "-404", body: "No encontrado" /*imagen: "goku"*/
                //.importante
    )
    
    var body: some View {
        HStack(spacing: 10){
            /*Image(noticia_presentar.imagen)
                .resizable()
                .scaledToFit()
                .frame(width: 100)
                .clipShape( Circle() )*/
            
            VStack{
                HStack{
                    Text(publicacion.title)
                        .lineLimit(1)
                        .fontWeight(.bold)
                        .foregroundStyle(Color.indigo)
                        
                    Spacer()
                }
                
                //Spacer()
                
                HStack{
                    Text(publicacion.body)
                        .lineLimit(2)
                    Spacer()
                }
            }
        }
        .frame(minHeight: 80, idealHeight: 75, maxHeight: 100)
        .padding(10)
        .background{
            Rectangle()
                .foregroundStyle(Color.cyan.opacity(0.6))
                .cornerRadius(10)
                //.padding(-10)
        }
        .padding(5)
    }
}

#Preview {
    Encabezado()
}
