//
//  PokemonCardView.swift
//  ExercicePokémon
//
//  Created by Apprenant 102 on 24/11/2026.
//

import SwiftUI

struct PokemonCardView: View {
    let pokemon: PokemonModel // Pokemon est vide elle point justes
    // Reçoit pokemon, elle pointe vers le même objet que celui du ViewModel, elle pointe vers un pokemon, on ne met pas un tableau car sinon elle devrait choisir quoi afficher
    // Le type est PokemonModel (la fiche SwiftData), elle pointe vers le même objet que celui de la base

    // Propriété calculée : récupère la couleur du 1er type en sécurité
    // .first renvoie un optionnel (PokemonType?) : nil si le tableau est vide, au lieu de planter avec [0]
    // ?? = valeur de secours si c'est nil (ici .gray)
    private var cardColor: Color {
        pokemon.types.first?.colorType ?? .gray
    }

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 20)
            // Ordre des modificateurs : Ils s'appliquent de haut en bas
                .fill(cardColor.opacity(0.8))
                .frame(width: 360, height: 140)
                .glassEffect(.regular, in: RoundedRectangle(cornerRadius: 20))

            HStack {
                VStack(alignment: .leading, spacing: 8) {
                    Text(pokemon.name)
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundStyle(.white)

                    HStack {
                        ForEach(pokemon.types, id: \.self) { type in // Hashable id: \.self, ici pas obligatoire car on à déjà protocole ID la class
                            // Répète une vue pour chaque élément d'une liste
                            ZStack {
                                Text(type.rawValue)
                                    .frame(width: 65, height: 25)
                                    .glassEffect(
                                        .regular.tint(type.colorType),
                                        in: RoundedRectangle(cornerRadius: 6)
                                    )
                                    .font(.caption)
                                    .fontWeight(.bold)
                                    .foregroundStyle(.white)
                            }
                        }
                    }
                }
                Spacer()
                AsyncImage(url: URL(string: pokemon.imageLink)) { image in
                    image
                        .resizable()
                        .scaledToFit()
                } placeholder: {
                    EmptyView()
                }
                .frame(width: 120, height: 120)
            }
            .padding()
            .frame(width: 360, height: 140)
        }
    }
}

#Preview {
    PokemonCardView(pokemon: makeSamplePokemons()[1])
    // Plus de tableau global "pokemons", on prend un Pokémon d'exemple (PokemonSamples.swift)
    // La carte ne lit que le Pokémon, elle n'a pas besoin de la base : pas de modelContainer ici
}
