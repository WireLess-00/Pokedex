//
//  PokemonMovieView.swift
//  PokedexV4
//
//  Created by Apprenant 102 on 03/12/2026.
//

import SwiftUI
import AVKit // Pour AVPlayer et VideoPlayer (.mov)

struct PokemonMovieView: View {
    // Optionnel (?) : contient le lecteur vidéo si le fichier .mov est trouvé, sinon nil
    @State private var player: AVPlayer?

    init(pokemonName: String) {
        if let movieLocation = Bundle.main.url(forResource: pokemonName, withExtension: "mov") {
            // Initialise le @State dans un init avec _player
            _player = State(initialValue: AVPlayer(url: movieLocation))
        } else {
            _player = State(initialValue: nil)
        }
    }

    var body: some View {
        ZStack {
            Color.black.opacity(0.85)
                .ignoresSafeArea()

            // if let : affiche la vidéo uniquement si player n'est pas nil
            if let player {
                VideoPlayer(player: player)
                    .frame(height: 220)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                    .padding()
                    .onAppear {
                        player.play()
                    }
                    .onDisappear {
                        player.pause()
                    }
            } else {
                Text("Fichier vidéo introuvable")
                    .foregroundStyle(.white)
            }
        }
    }
}

#Preview {
    PokemonMovieView(pokemonName: "bulbizarre")
}
