//
//  PokedexApp.swift
//  ExercicePokémon
//
//  Created by Apprenant 102 on 24/11/2026.
//

import SwiftUI
import SwiftData // donne accès à .modelContainer

@main
struct PokedexApp: App { // App est un protocol : il a un body qui décrit les fenêtres
    @State private var viewModel = PokedexViewModel()
    // @State garde une valeur qui appartient à une vue et qui change : Quand elle change, la vue se redessine
    // Ici sert à posséder le ViewModel : il est créé une fois et gardé en vie pendant toute la durée de l'appli : Sans lui, SwiftUI pourrait le recréer, et on perdrais le filtre
    // $ Binding : $ donne un lien vers une variable, pas une copie, permet de lire et de modifier
    var body: some Scene {
        WindowGroup {
            SplashScreenView() // On lance maintenant la TabView (qui contient PokemonListView et PokemonMapView)
                .environment(viewModel)
                // = Étagère commune : On y dépose un objet une fois en haut, et toutes les vues en dessous peuvent le prendre, sans qu'on le passe de vue en vue = Objet partagé pour toute l'app
        }
        .modelContainer(for: PokemonModel.self)
        // ModelContainer = le moteur / le bâtiment qui gère la vraie base de données sur le disque
        // Il crée la base à partir de la classe @Model (PokemonModel.self = le type lui-même, le moule)
        // Il dépose le modelContext dans environnement de toutes les vues en dessous :
        // Donc @Query et @Environment(\.modelContext) marchent dans les vues
    }
}

/*Les VIEW  ── demandent ──►  le VIEWMODEL  ── utilise ──►  le MODEL
(affichage)  ◄── données ──── (logique)                   (données)*/
