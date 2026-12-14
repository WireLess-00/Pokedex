//
//  PokemonDetailView.swift
//  ExercicePokémon
//
//  Created by Apprenant 102 on 25/11/2026.
//

import SwiftUI
import SwiftData // Pour utiliser le modelContext (ModelContext)

struct PokemonDetailView: View {
    let pokemon: PokemonModel

    @Environment(\.modelContext) private var dbContext
    @Environment(\.dismiss) private var dismiss
    @Environment(PokedexViewModel.self) private var viewModel
    @State private var showDeleteAlert = false

    @State private var showVideo = false

    private var headerColor: Color {
        pokemon.types.first?.colorType ?? .gray
    }

    var body: some View {
        ZStack {
            headerColor.opacity(0.8)
                .ignoresSafeArea()

            VStack {
                Spacer()
                RoundedRectangle(cornerRadius: 32)
                    .fill(Color.background)
                    .frame(height: 440)
            }
            .ignoresSafeArea(edges: .bottom)

            ScrollView {
                VStack(spacing: 16) {
                    VStack(alignment: .leading, spacing: 12) {
                        Text(pokemon.name)
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundStyle(.white)

                        HStack {
                            ForEach(pokemon.types, id: \.self) { type in
                                ZStack {
                                    RoundedRectangle(cornerRadius: 8)
                                        .fill(type.colorType)
                                        .frame(width: 70, height: 30)
                                    Text(type.rawValue)
                                        .font(.subheadline)
                                        .fontWeight(.bold)
                                        .foregroundStyle(.white)
                                }
                            }
                        }

                        HStack(spacing: 12) {
                            Button {
                                SoundManager.shared.playResourceSound(soundName: pokemon.name.lowercased())
                            } label: {
                                HStack(spacing: 6) {
                                    Image(systemName: "speaker.wave.2.fill")
                                    Text("Son")
                                        .font(.subheadline)
                                        .fontWeight(.bold)
                                }
                                .foregroundStyle(.white)
                                .padding(.horizontal, 14)
                                .padding(.vertical, 8)
                                .background(.black.opacity(0.35), in: Capsule())
                            }
                            .buttonStyle(.plain)

                            Button {
                                showVideo.toggle()
                            } label: {
                                HStack(spacing: 6) {
                                    Image(systemName: showVideo ? "xmark.circle.fill" : "play.rectangle.fill")
                                    Text(showVideo ? "Fermer vidéo" : "Vidéo")
                                        .font(.subheadline)
                                        .fontWeight(.bold)
                                }
                                .foregroundStyle(.white)
                                .padding(.horizontal, 14)
                                .padding(.vertical, 8)
                                .background(.black.opacity(0.35), in: Capsule())
                            }
                            .buttonStyle(.plain)
                        }

                        if showVideo {
                            PokemonMovieView(pokemonName: pokemon.name.lowercased())
                        } else {
                            AsyncImage(url: URL(string: pokemon.imageLink)) { image in
                                image
                                    .resizable()
                                    .scaledToFit()
                            } placeholder: {
                                EmptyView()
                            }
                            .frame(height: 220)
                            .frame(maxWidth: .infinity)
                        }
                    }
                    .padding(.horizontal)

                    VStack(alignment: .leading, spacing: 16) {
                        Text("À propos")
                            .font(.title3)
                            .fontWeight(.bold)
                        HStack {
                            Text("Types :")
                                .fontWeight(.bold)
                            ForEach(pokemon.types, id: \.self) { type in
                                ZStack {
                                    RoundedRectangle(cornerRadius: 6)
                                        .fill(type.colorType)
                                        .frame(width: 55, height: 25)
                                    Text(type.rawValue)
                                        .font(.caption)
                                        .fontWeight(.bold)
                                }
                            }
                        }
                        HStack(spacing: 24) {
                            Text("Taille : \(pokemon.height) cm")
                            Text("Poids : \(String(format: "%.1f", pokemon.weight)) kg")
                        }
                        Text("Description :")
                            .fontWeight(.bold)
                        Text(pokemon.presentation)
                    }
                    .foregroundStyle(.white)
                    .padding(24)
                    .frame(maxWidth: .infinity, alignment: .topLeading)
                }
                .padding(.top, 8)
            }
        }
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    showDeleteAlert = true
                } label: {
                    Image(systemName: "trash")
                }
            }
        }
        .alert("Supprimer \(pokemon.name) ?", isPresented: $showDeleteAlert) {
            Button("Annuler", role: .cancel) { }
            Button("Supprimer", role: .destructive) {
                viewModel.deletePokemon(pokemon, dbContext: dbContext)
                dismiss()
            }
        } message: {
            Text("Cette action supprimera définitivement \(pokemon.name) de la base de données.")
        }
    }
}

#Preview {
    NavigationStack {
        PokemonDetailView(pokemon: makeSamplePokemons()[0])
            .environment(PokedexViewModel())
    }
    .modelContainer(for: PokemonModel.self, inMemory: true)
    .preferredColorScheme(.dark)
}
