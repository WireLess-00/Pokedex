//
//  PokemonListView.swift
//  ExercicePokémon
//
//  Created by Apprenant 102 on 25/11/2026.
//

import SwiftUI
import SwiftData // Donne accès à @Query et au contexte SwiftData

struct PokemonListView: View {
    @Environment(PokedexViewModel.self) var viewModel
    // @Environment on le prend dans l'étagère grâce à PokemonApp

    // On récupère le contexte pour pouvoir insérer des Pokémon de base
    @Environment(\.modelContext) private var dbContext

    // @Query = lit tous les PokemonModel enregistrés, se redessine si la base change
    // sort: trie par date d'ajout, .forward = du plus ancien au plus récent
    // \PokemonModel.creationDate = un chemin vers la propriété, pas sa valeur
    @Query(sort: \PokemonModel.creationDate, order: .forward) private var allPokemons: [PokemonModel]

    // Propriété calculée = la liste filtrée
    private var displayedPokemons: [PokemonModel] {
        viewModel.pokemonsAffiches(parmi: allPokemons)
    }

    var body: some View {
        NavigationStack {
            ZStack {
                Color.background
                    .ignoresSafeArea()

                VStack {
                    ScrollView(.horizontal) {
                        HStack {
                            Button {
                                viewModel.toutAfficher()
                            } label: {
                                ZStack {
                                    RoundedRectangle(cornerRadius: 12)
                                        .fill(Color.gray.opacity(viewModel.aucunFiltre ? 1 : 0.4))
                                        .frame(width: 70, height: 35)
                                    Text("Tous")
                                        .font(.subheadline)
                                        .fontWeight(.bold)
                                        .foregroundStyle(.white)
                                }
                            }

                            ForEach(PokemonType.allCases) { type in
                                // Le type in donne un nom à l'élément en cours = une closure : on donne à ForEach pour qu'il l'exécute à chaque tour
                                Button {
                                    viewModel.filtrer(par: type)
                                } label: {
                                    ZStack {
                                        RoundedRectangle(cornerRadius: 12)
                                            .fill(type.colorType.opacity(viewModel.estSelectionne(type) ? 1 : 0.4))
                                            .frame(width: 70, height: 35)
                                            .glassEffect(.regular.interactive(), in: RoundedRectangle(cornerRadius: 12))
                                        // .glassEffect est un modificateur directe alors que .ultraThinMaterial doit passer par un .background
                                        // Il prend 2 paramètres : .regular.interactive = comment la glas se comporte et in: La forme du contour de la vitre
                                        // .regular , .clear = verre très transparent, .tint(Color) = teindre le verre trandparent, .interactive() = Réaction en plus au toucher
                                        Text(type.rawValue) // la propriété rawValue permet d'accéder à la valeur brute d'une énum
                                            .font(.subheadline)
                                            .fontWeight(.bold)
                                            .foregroundStyle(.white)
                                    }
                                }
                            }
                        }
                        .padding(.horizontal)
                    }

                    // 3 cas :
                    if allPokemons.isEmpty {
                        // Cas 1 : la base de données est vide
                        Spacer()
                        Text("Aucun pokemon en base de données !")
                            .font(.headline)
                            .foregroundStyle(.white)
                        Spacer()
                    } else if displayedPokemons.isEmpty {
                        // Cas 2 : la base contient des Pokémon, mais aucun n'a les types cochés
                        Spacer()
                        VStack(spacing: 8) {
                            Text("Aucun pokemon ne possède ces types :")
                                .font(.headline)
                                .foregroundStyle(.white)
                            ForEach(viewModel.typesSelectionnes) { type in
                                // typesSelectionnes = un guichet du ViewModel (selectedTypes reste private)
                                ZStack {
                                    RoundedRectangle(cornerRadius: 6)
                                        .fill(type.colorType)
                                        .frame(width: 65, height: 25)
                                    Text(type.rawValue)
                                        .font(.caption)
                                        .fontWeight(.bold)
                                        .foregroundStyle(.white)
                                }
                            }
                        }
                        Spacer()
                    } else {
                        // Cas 3 : on affiche les cartes
                        ScrollView {
                            VStack {
                                ForEach(displayedPokemons) { pokemon in
                                    NavigationLink {
                                        PokemonDetailView(pokemon: pokemon)
                                    } label: {
                                        PokemonCardView(pokemon: pokemon)
                                    }
                                }
                            }
                        }
                    }
                }
            }
            .onAppear {
                if allPokemons.isEmpty {
                    for pokemon in makeSamplePokemons() {
                        dbContext.insert(pokemon)
                    }
                }
            }
            .toolbarColorScheme(.dark, for: .navigationBar)
            .toolbar {
                // Titre agrandi en face du bouton +
                ToolbarItem(placement: .principal) {
                    Text("Pokédex")
                        .font(.title) // Teste .title, .title2 ou .system(size: 28, weight: .black)
                        .fontWeight(.black)
                        .foregroundStyle(.white)
                }

                // Ton bouton + à droite
                ToolbarItem(placement: .topBarTrailing) {
                    NavigationLink {
                        AddPokemonView()
                    } label: {
                        Image(systemName: "plus")
                            .foregroundStyle(.white)
                    }
                }
            }
        }
    }
}

#Preview {
    PokemonListView()
        .environment(PokedexViewModel())
        .modelContainer(for: PokemonModel.self, inMemory: true)
        .preferredColorScheme(.dark)
}
