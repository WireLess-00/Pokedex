//
//  PokemonTypeColor.swift
//  ExercicePokemon
//
//  Created by Apprenant 102 on 28/11/2026.
//

import SwiftUI

extension PokemonType { // extension PokemonType = Ajoute à PokemonType
// Propriété calculée : Calcul seulement
    var colorType: Color {
        switch self { // = Regarde quel choix je suis = self = l'objet lui-même
        // Un switch doit traiter tous les cas !
        case .grass:    return .grass
        case .poison:   return .poison
        case .fire:     return .fire
        case .water:    return .water
        case .bug:      return .bug
        case .normal:   return .normal
        case .flying:   return .flying
        case .electric: return .electric
        case .fairy:    return .fairy
        case .fighting:   return .fighting
        case .ground:      return .ground
        case .rock:    return .rock
        case .psychic:      return .psychic
        case .ice:    return .ice
        case .ghost:  return .ghost
        case .dragon:   return .dragon
        case .dark:     return .dark
        case .steel:    return .steel
        }
    }
}
