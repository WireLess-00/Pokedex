//
//  PokemonMapView.swift
//  PokedexV3
//
//  Created by Apprenant 102 on 03/12/2026.
//

import SwiftUI
import SwiftData // Pour utiliser le modelContext
import MapKit

struct PokemonMapView: View {
    // @Query lit tous les Pokémon enregistrés dans SwiftData
    @Query(sort: \PokemonModel.creationDate, order: .forward) private var allPokemons: [PokemonModel]
    @Environment(PokedexViewModel.self) private var viewModel
    // Position de départ sur Toulouse
    @State private var cameraPosition: MapCameraPosition = .region(
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: 43.6044, longitude: 1.4436),
            span: MKCoordinateSpan(latitudeDelta: 0.10, longitudeDelta: 0.10)
        )
    )
    @State private var selectedPokemon: PokemonModel? = nil
    
    private var displayedPokemons: [PokemonModel] {
        viewModel.pokemonsAffiches(parmi: allPokemons)
    }

    var body: some View {
        NavigationStack {
            ZStack {
                Map(position: $cameraPosition) {
                    ForEach(displayedPokemons) { pokemon in
                        // "if let" vérifie qu'ils existent bien (pas nil) avant d'afficher le pin
                        if let lat = pokemon.latitude, let lon = pokemon.longitude {
                            Annotation(pokemon.name, coordinate: CLLocationCoordinate2D(latitude: lat, longitude: lon)) {
                                Button {
                                    selectedPokemon = pokemon
                                } label: {
                                    VStack(spacing: 4) {
                                        ZStack {
                                            Circle()
                                                .fill(.white)
                                                .frame(width: 52, height: 52)
                                                .shadow(radius: 3)

                                            AsyncImage(url: URL(string: pokemon.imageLink)) { phase in
                                                if let image = phase.image {
                                                    image
                                                        .resizable()
                                                        .scaledToFit()
                                                        .frame(width: 44, height: 44)
                                                } else {
                                                    Image(systemName: "sparkles")
                                                        .font(.title3)
                                                        .foregroundStyle(.purple)
                                                }
                                            }
                                        }

                                        Text(pokemon.name)
                                            .font(.caption2)
                                            .fontWeight(.bold)
                                            .foregroundStyle(.white)
                                            .padding(.horizontal, 8)
                                            .padding(.vertical, 3)
                                            .background(.black.opacity(0.8), in: Capsule())
                                    }
                                }
                                .buttonStyle(.plain) // Garde l'apparence exacte du pin
                            }
                        }
                    }
                }

                VStack {
                    HStack {
                        Spacer()
                        Text("Carte")
                            .font(.largeTitle)
                            .fontWeight(.black)
                        Spacer()
                    }
                    .padding(.horizontal)
                    .padding(.top, -40)

                    Spacer()
                    HStack {
                        Spacer()
                        Button {
                            cameraPosition = viewModel.recentrerSurToulouse()
                        } label: {
                            Image(systemName: "scope")
                                .font(.title3)
                                .foregroundStyle(.purple)
                                .frame(width: 44, height: 44)
                        }
                        .background(.black.opacity(0.6), in: Circle())
                        .padding()
                    }
                }
            }
            .navigationDestination(item: $selectedPokemon) { pokemon in
                PokemonDetailView(pokemon: pokemon)
            }
        }
    }
}

#Preview {
    PokemonMapView()
        .environment(PokedexViewModel())
        .modelContainer(for: PokemonModel.self, inMemory: true)
}
