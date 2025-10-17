//
//  PracticaNavApp.swift
//  PracticaNav
//
//  Created by alumno on 10/1/25.
//

import SwiftUI

@main
struct PracticaNavApp: App {
    @State var controlador_app = ControladorGeneral()
    
    var body: some Scene {
        WindowGroup {
            NavegacionPrincipal()
                .environment(controlador_app)
        }
    }
}
