//
//  PokemonType.swift
//  ExercicePokémon
//
//  Created by Apprenant 102 on 26/11/2026.
//

import Foundation

// Enumération = Liste fermée de choix
enum PokemonType: String, CaseIterable, Identifiable, Codable { // Identifiable = Protocole
    // Pour utiliser rawValue, l'enum doit hériter d'un type de base
    // Ajoute allCases (liste de tous les choix) + fabrique 9 boutons dans la barre de filtres
    case grass = "Plante"
    case poison = "Poison"
    case fire = "Feu"
    case water = "Eau"
    case bug = "Insecte"
    case normal = "Normal"
    case flying = "Vol"
    case electric = "Électrik"
    case fairy = "Fée"
    case fighting = "Combat"
    case ground = "Sol"
    case rock = "Roche"
    case psychic = "Psy"
    case ice = "Glace"
    case ghost = "Spectre"
    case dragon = "Dragon"
    case dark = "Ténèbres"
    case steel = "Acier"
    
    // On récupère le String avec .rawValue
    
    var id: String {
        rawValue
    }
    // id unique, on le donne avec RawValue, différent pour chaques String
}
