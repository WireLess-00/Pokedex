//
//  SoundManager.swift
//  PokedexV4
//
//  Created by Apprenant 102 on 03/12/2026.
//

import Foundation
import AVFoundation // Pour lire les fichiers audio (.mp3)

final class SoundManager {
    // static : appartient à la classe SoundManager
    // shared : une seule instance partagée dans toute l'app
    static let shared = SoundManager()

    // Optionnel (?) : vaut nil tant qu'aucun son n'est lancé
    private var soundPlayer: AVAudioPlayer?

    func playResourceSound(soundName: String) {
        // Cherche "soundName.mp3" dans les fichiers de l'app (renvoie URL? : nil si absent)
        if let soundLocation = Bundle.main.url(forResource: soundName, withExtension: "mp3") {
            // do / try / catch : gère une éventuelle erreur de lecture sans faire planter l'app
            do {
                soundPlayer = try AVAudioPlayer(contentsOf: soundLocation)
                // ?. : appelle play() seulement si soundPlayer n'est pas nil
                soundPlayer?.play()
            } catch {
                print("Erreur lors de la lecture : \(error.localizedDescription)")
            }
        } else {
            print("Le son \(soundName) n'existe pas")
        }
    }
}
