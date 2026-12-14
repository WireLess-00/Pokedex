//
//  AddPokemonView.swift
//  PokedexV3
//
//  Created by Apprenant 102 on 03/12/2026.
//

import SwiftUI
import SwiftData // Pour utiliser le modelContext (ModelContext)
import MapKit // Pour la Map

struct AddPokemonView: View {
    // On récupère le contexte déposé par .modelContainer, pour     ajouter
    @Environment(\.modelContext) private var dbContext
    @Environment(\.dismiss) private var dismiss
    @Environment(PokedexViewModel.self) private var viewModel

    @State private var name = ""
    @State private var height = 50.0 // Double : Slider
    @State private var weight = 5.0
    @State private var types: [PokemonType] = []
    // Je fait un Set pas un Tableau donc l'ordre compte, le premier type choisi donne la couleur de la carte (types[0])
    @State private var presentation = ""
    @State private var imageLink = ""

    // Optionnel : coordonnées choisies sur la carte par l'utilisateur (nil tant que pas donnéé)
    @State private var selectedCoordinate: CLLocationCoordinate2D? = nil

    // Propriété calculée : bouton "Créer" actif que si nom ok + type ok
    private var formulaireValide: Bool {
        !name.isEmpty && !types.isEmpty
    }

    var body: some View {
        ZStack {
            Color.background
                .ignoresSafeArea()
            ScrollView {
                VStack(spacing: 16) {
                    Text("Nouveau Pokémon")
                        .font(.title)
                        .fontWeight(.black)
                        .foregroundStyle(.blue)
                        .padding(.top, -16)

                    // $ pour lire et modifier
                    TextField("", text: $name, prompt: Text("Nom").foregroundStyle(.gray))
                        .foregroundStyle(.white)
                        .padding(10)
                        .background(.whiteBlue)
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                        .overlay(
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(.white, lineWidth: 0.5)
                        )

                    VStack {
                        Slider(value: $height, in: 10...200, step: 1)
                        Text("Taille : \(Int(height)) cm") // Int(...) enlève la virgule pour l'affichage
                            .foregroundStyle(.white)
                    }
                    VStack {
                        Slider(value: $weight, in: 1...100, step: 0.1)
                        Text("Poids : \(String(format: "%.1f", weight)) kg") // une décimale
                            .foregroundStyle(.white)
                    }

                    Text("Type(s) du pokemon (2 maximum) :")
                        .foregroundStyle(.white)
                    Text("Le premier choisi donne la couleur de la carte")
                        .font(.caption)
                        .foregroundStyle(.gray)

                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())], spacing: 8) {
                        ForEach(PokemonType.allCases) { type in
                            Button {
                                viewModel.toggleType(type, in: &types)
                            } label: {
                                ZStack {
                                    RoundedRectangle(cornerRadius: 12)
                                        .fill(type.colorType.opacity(types.contains(type) ? 1 : 0.4))
  
                                        .frame(height: 35)
                                    HStack(spacing: 4) {
                                        Text(type.rawValue)
                                            .font(.subheadline)
                                            .fontWeight(.bold)
                                            .foregroundStyle(.white)
                                        if types.contains(type) {
                                            Image(systemName: "checkmark.circle.fill")
                                                .foregroundStyle(.white)
                                        }
                                    }
                                }
                            }
                        }
                    }

                    // axis: .vertical = Champ grandit en hauteur si le texte est long
                    TextField("", text: $presentation, prompt: Text("Description du pokémon").foregroundStyle(.gray), axis: .vertical)
                        .lineLimit(4...8)
                        .foregroundStyle(.white)
                        .padding(10)
                        .background(.whiteBlue)
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                        .overlay(
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(.white, lineWidth: 0.5)
                        )

                    TextField("", text: $imageLink, prompt: Text("URL de l'image").foregroundStyle(.gray))
                        .foregroundStyle(.white)
                        .keyboardType(.URL)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .padding(10)
                        .background(.whiteBlue)
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                        .overlay(
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(.white, lineWidth: 0.5)
                        )

                    AsyncImage(url: URL(string: imageLink)) { image in
                        image
                            .resizable()
                            .scaledToFit()
                    } placeholder: {
                        EmptyView()
                    }
                    .frame(height: imageLink.isEmpty ? 0 : 120)

                    VStack(alignment: .leading, spacing: 10) {
                        Text("Emplacement sur la carte (optionnel) :")
                            .foregroundStyle(.white)
                        Text("Appuie sur la carte pour placer le repère")
                            .font(.subheadline)
                            .foregroundStyle(.gray)

                        // MapReader : Convertir l'endroit où l'on appuie à l'écran en coordonnées GPS (latitude / longitude)
                        MapReader { proxy in
                            Map {
                                // if let : Affiche le repère que si selectedCoordinate n'est pas nil
                                if let coord = selectedCoordinate {
                                    Annotation(name.isEmpty ? "Pokémon" : name, coordinate: coord) {
                                        VStack(spacing: 4) {
                                            AsyncImage(url: URL(string: imageLink)) { image in
                                                image
                                                    .resizable()
                                                    .scaledToFit()
                                            } placeholder: {
                                                Image(systemName: "mappin.circle.fill")
                                                    .font(.title2)
                                                    .foregroundStyle(.red)
                                            }
                                            .frame(width: 40, height: 40)
                                            .background(.white, in: Circle())

                                            Text(name.isEmpty ? "Pokémon" : name)
                                                .font(.caption2)
                                                .fontWeight(.bold)
                                                .padding(.horizontal, 6)
                                                .padding(.vertical, 2)
                                                .background(.black.opacity(0.75), in: Capsule())
                                                .foregroundStyle(.white)
                                        }
                                    }
                                }
                            }
                            .frame(height: 220)
                            .clipShape(RoundedRectangle(cornerRadius: 16))
                            .onTapGesture { position in
                                // proxy.convert renvoie un optionnel (CLLocationCoordinate2D?), donc "if let" vérifie qu'on a bien une coordonnée
                                if let coordinate = proxy.convert(position, from: .local) {
                                    selectedCoordinate = coordinate
                                }
                            }
                        }

                        if let coord = selectedCoordinate {
                            HStack {
                                Text("Lat: \(String(format: "%.4f", coord.latitude)), Lon: \(String(format: "%.4f", coord.longitude))")
                                    .font(.caption)
                                    .foregroundStyle(.gray)
                                Spacer()
                                Button("Retirer") {
                                    selectedCoordinate = nil // remet l'optionnel à nil
                                }
                                .font(.caption)
                                .foregroundStyle(.red)
                            }
                        }
                    }
                    .padding(.top, -18)
                }
                .padding()
            }
        }
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("Créer") {
                    viewModel.savePokemon(
                        name: name,
                        height: height,
                        weight: weight,
                        types: types,
                        imageLink: imageLink,
                        presentation: presentation,
                        selectedCoordinate: selectedCoordinate,
                        dbContext: dbContext
                    )
                    dismiss()
                }
                .disabled(!formulaireValide) // grisé si formulaire pas ok
            }
        }
    }
}

#Preview {
    NavigationStack {
        AddPokemonView()
            .environment(PokedexViewModel())
    }
    .modelContainer(for: PokemonModel.self, inMemory: true)
}
