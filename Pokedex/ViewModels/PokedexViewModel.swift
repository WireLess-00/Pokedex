//
//  PokedexViewModel.swift
//  ExercicePokémon
//
//  Created by Apprenant 102 on 25/11/2026.
//

import SwiftUI
import MapKit
import Observation
import SwiftData

@Observable
// @Observable sert à une classe, SwiftUI surveille les changements
final class PokedexViewModel {
    // class = le ViewModel est un objet partagé par toute l'appli (type de référence, tout le monde voit le même), et @Observable ne marche que sur une classe
    // final = personne n'a le droit d'hériter de cette classe, ici c'est car on n'hérite pas d'un ViewModel donc on bloque les classes filles

    // MÉMOIRE DU VIEWMODEL :

    // Les Pokémon = SwiftData, lus par @Query (@Query ne marche que dans une vue, pas dans un ViewModel)
    // Le ViewModel garde seulement l'état du filtre : les types cochés

    private var selectedTypes: Set<PokemonType> = [] // Encapsulation, Les views ne peuvent pas lire selectedTypes, mais elles peuvent poser une question, un booléen
    // ViewModel modifie l'état du filtre, Les vues posent des questions via estSelectionne
    // Set = pas d'ordres, pas de doublons (sac de billes), l'inverse d'un []

    // FILTRAGE :

    // Fonction appelée par la Vue quand l'utilisateur appuie sur un bouton de type
    func filtrer(par type: PokemonType) {
        // Mettre à jour le sac des types sélectionnés
        if selectedTypes.contains(type) { // true ou false -> Est-ce que ce type était déjà coché ?
            selectedTypes.remove(type) // Si oui retire
        } else { // Si Non
            selectedTypes.insert(type) // ajoute (rien si déjà présent) .insert car on utilise set (on le coche)
        }
    }

    // La vue donne la liste complète (de @Query) et le ViewModel renvoie la liste à afficher
    func pokemonsAffiches(parmi allPokemons: [PokemonModel]) -> [PokemonModel] {
        if selectedTypes.isEmpty { // Aucun filtre = on renvoie tout le monde
            return allPokemons
        }

        var filteredPokemons: [PokemonModel] = [] // Liste temporaire pour le résultat

        // On passe en revue chaque Pokémon un par un
        for pokemon in allPokemons {
            var correspond = false // var correspond = Un drapeau booléen qui sert à mémoriser, ici on le baisse au départ = false

            // On vérifie chaque type que l'utilisateur a sélectionné dans le sac
            for typeChoisi in selectedTypes {
                // Est-ce que ce Pokémon possède ce type ? (un Pokémon peut avoir 1 ou 2 types, ex: Bulbizarre = Plante + Poison)
                if pokemon.types.contains(typeChoisi) { // true ou false
                    correspond = true // On lève le drapeau dès qu'on trouve une raison de garder le Pokémon (un type selectionné)
                }
            }
            // Après avoir vérifié tous les types sélectionnés : si le drapeau est levé, on garde ce Pokémon
            if correspond { // On regarde à la fin si le drapeau est levé
                filteredPokemons.append(pokemon) // ajoute à la fin
            }
        }
        return filteredPokemons // On renvoie le résultat à la vue
    }

    /*
         avec .filter - Cours :
         return allPokemons.filter { pokemon in
             pokemon.types.contains { selectedTypes.contains($0) }
         }

         1. allPokemons.filter { pokemon in ... }
            -> La méthode ".filter" parcourt automatiquement "allPokemons" élément par élément (comme le "for pokemon in allPokemons").
            -> À chaque tour, le Pokémon en cours s'appelle "pokemon".
            -> ".filter" attend une réponse booléenne (true ou false) :
               - Si le bloc renvoie TRUE  -> Swift garde le Pokémon dans le nouveau tableau.
               - Si le bloc renvoie FALSE -> Swift jette le Pokémon.

         2. pokemon.types.contains { ... }
            -> Remplace ta boucle "for typeChoisi in selectedTypes" + le drapeau "correspond".
            -> ".contains { ... }" regarde les types du Pokémon actuel (par exemple [.grass, .poison]) un par un.
            -> "$0" est le raccourci de Swift pour désigner l'élément en cours (ici, un des types du Pokémon).

         3. selectedTypes.contains($0)
            -> Demande au sac "selectedTypes" : "Est-ce que tu contiens ce type ($0) ?"
            -> Dès qu'UN SEUL type du Pokémon est trouvé dans "selectedTypes", ".contains" s'arrête immédiatement et renvoie TRUE (exactement comme ton drapeau "correspond = true").
            -> Si aucun type ne correspond, il renvoie false.
     */

    // RÉINITIALISATION DES FILTRES :

    // Fonction appelée par le bouton "Tous"
    func toutAfficher() { // On vide le sac de types sélectionnés
        selectedTypes = []
        // Plus de displayedPokemons à remettre à jour, la liste est recalculée par pokemonsAffiches(parmi:)
    }

    // LES "GETTERS" / QUESTIONS POUR LA VUE (LECTURE SEULE) :

    // Questions que la vue peut poser (sans voir selectedTypes)
    // La vue a besoin de savoir si un bouton de type doit apparaître "allumé" (sélectionné) ou "éteint",
    // mais on ne lui donne pas accès direct à "selectedTypes" pour qu'elle ne puisse pas le modifier par erreur
    func estSelectionne(_ type: PokemonType) -> Bool {
        selectedTypes.contains(type) // true ou false
    }

    // Propriété calculée : permet à la vue de savoir facilement si aucun filtre n'est actif (ex: pour allumer le bouton "Tous")
    var aucunFiltre: Bool {
        selectedTypes.isEmpty // vrai si le sac est vide
    }

    // Un autre "guichet" en lecture seule : la liste des types cochés, pour les afficher quand le filtre ne trouve aucun Pokémon
    // On parcourt allCases (dans l'ordre de l'enum) pour que l'ordre soit toujours le même, car un Set n'a pas d'ordre
    var typesSelectionnes: [PokemonType] {
        var liste: [PokemonType] = []
        for type in PokemonType.allCases {
            if selectedTypes.contains(type) {
                liste.append(type)
            }
        }
        return liste
    }
    // Position de carte centrée sur Toulouse
    func recentrerSurToulouse() -> MapCameraPosition {
        .region(
            MKCoordinateRegion(
                center: CLLocationCoordinate2D(latitude: 43.6044, longitude: 1.4436),
                span: MKCoordinateSpan(latitudeDelta: 0.10, longitudeDelta: 0.10)))
    }
    // Clique sur un type : s'il est déjà choisi on le retire, sinon on l'ajoute
        func toggleType(_ type: PokemonType, in types: inout [PokemonType]) {
            if let index = types.firstIndex(of: type) {
                // firstIndex(of:) renvoie la position
                // if let = "si on a trouvé une position, appelle-la index
                types.remove(at: index)
            } else if types.count < 2 {
                types.append(type)
            }
        }

        // Fabrique le Pokémon avec init, puis on le range dans la base avec .insert
        func savePokemon(
            name: String,
            height: Double,
            weight: Double,
            types: [PokemonType],
            imageLink: String,
            presentation: String,
            selectedCoordinate: CLLocationCoordinate2D?,
            dbContext: ModelContext
        ) {
            let newPokemon = PokemonModel(
                name: name,
                height: Int(height),
                weight: weight,
                types: types,
                imageLink: imageLink,
                presentation: presentation,
                latitude: selectedCoordinate?.latitude,
                longitude: selectedCoordinate?.longitude
            )
            dbContext.insert(newPokemon) // Insert le Pokemon dans la base
        }
    // Supprime le Pokémon sélectionné de la base SwiftData
        func deletePokemon(_ pokemon: PokemonModel, dbContext: ModelContext) {
            dbContext.delete(pokemon)
        }
}
