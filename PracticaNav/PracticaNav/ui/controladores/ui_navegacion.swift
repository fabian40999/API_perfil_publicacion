//
//  ui_navegacion.swift
//  PracticaNav
//
//  Created by alumno on 10/1/25.
//

import SwiftUI

enum Pestañas{
    //var id: object
    case Configuracion
    case Galeria
    case Noticias
    case Inicio
}

struct NavegacionPrincipal: View {
    @State var pestaña_actual: Pestañas = .Inicio
    var body: some View {
        TabView(selection: $pestaña_actual){
            Tab("Inicio", systemImage: "play", value: .Inicio){
                NavigationStack{
                    PantallaInicio()
                }
            }
            //.badge("EMFDYSI?")
            
            Tab("Noticias", systemImage: "newspaper", value: .Noticias){
                NavigationStack{
                    PantallaNoticias()
                }
            }
            .badge(noticias.count)
            
            Tab("Ajustes", systemImage: "gearshape.fill", value: .Configuracion){
                NavigationStack{
                    PantallaConfiguracion()
                }
            }
            
            Tab("Galería", systemImage: "photo.fill.on.rectangle.fill", value: .Galeria){
                NavigationStack{
                    PantallaGaleria()
                }
            }
            

        }
        
        
    }
}


#Preview {
    NavegacionPrincipal()
}
