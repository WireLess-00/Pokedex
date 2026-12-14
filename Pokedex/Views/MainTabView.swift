//
//  MainTabView.swift.swift
//  PokedexV3
//
//  Created by Apprenant 102 on 03/12/2026.
//

import SwiftUI
import SwiftData

struct MainTabView: View {
    var body: some View {
        TabView {
            Tab("Pokédex", systemImage: "list.bullet") {
                PokemonListView()
            }

            Tab("Carte", systemImage: "map") {
                PokemonMapView()
            }
        }
        // 1. Couleur de l'onglet actif (texte + icône sélectionnés)
        .tint(.pink) // ou Color.taCouleurPerso

        // 2. Couleur de fond de la barre d'onglets
        .toolbarBackground(Color.background, for: .tabBar)
        .toolbarBackgroundVisibility(.visible, for: .tabBar)
    }
}

#Preview {
    MainTabView()
        .environment(PokedexViewModel())
        .modelContainer(for: PokemonModel.self, inMemory: true)
        .preferredColorScheme(.dark)
}
