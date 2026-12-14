//
//  PokemonData.swift
//  ExercicePokémon
//
//  Created by Apprenant 102 on 24/11/2026.
//
import Foundation
import SwiftData

@Model
// @Model = transforme la classe en "fiche" qu'on peut enregistrer dans la base SwiftData
// Class : obligatoire (pas de struct) + un init(...)
// Types compatibles : String, Int, Double, Bool, Date, UUID, tableaux/sets de types compatibles ou d'autres classes @Model

final class PokemonModel { // class (Pokemon) = Moule à gâteaux
                              // Une classe est un type de référence, un Google Docs partagé par lien, si on envoies le lien à quelqu'un = le même document, et si l'un modifie, l'autre voit le changement : struct = photocopie
                              // Un gâteau (Bulbizarre) = Un objet

    // @Model est Identifiable donc plus de var id = UUID()

    // Hashable : Protocol qui attribue une empreinte unique, la plus part des types sont Hasable par défaut
    var name: String
    var height: Int
    var weight: Double
    var types: [PokemonType] // Un tableau d'enum : compatible car PokemonType est "Codable"
    var imageLink: String
    var presentation: String
    var creationDate: Date // Date d'ajout, sert à trier la liste dans @Query

    // Optionnels : le "?" signifie que le Pokémon peut avoir une latitude/longitude, ou "nil" (rien)
    var latitude: Double?
    var longitude: Double?

    init(
        name: String,
        height: Int,
        weight: Double,
        types: [PokemonType],
        imageLink: String,
        presentation: String,
        creationDate: Date = Date(),
        latitude: Double? = nil, // Valeur par défaut = nil (optionnel), donc pas obligatoire de le passer si on n'a pas de position
        longitude: Double? = nil
    ) {
        // init = Recette de fabrication : Liste les ingrédients à donner pour créer un Pokémon (Une struct écrit cette recette toute seule)
        // creationDate: Date = Date() : valeur par défaut = "maintenant", donc on n'a pas besoin de la donner quand on crée un Pokémon
        // self = moi même
        self.name = name // self.name (case de l'objet) = name (la valeur reçue en paramètre)
        self.height = height
        self.weight = weight
        self.types = types
        self.imageLink = imageLink
        self.presentation = presentation
        self.creationDate = creationDate
        self.latitude = latitude
        self.longitude = longitude
        // Range la valeur reçue dans ma propre case
    }
}

/*
 Exemple Optionnel (?) :
 Une boîte qui peut contenir une valeur... ou être vide (nil).
 Swift interdit qu'une variable normale (String, Double, Int) soit vide : le "?" l'autorise.

 var latitude: Double? = nil   // Boîte vide au départ (pas de position)
 latitude = 43.6044            // On met une valeur dans la boîte

 Comment ouvrir la boîte en sécurité (déballage / unwrapping) :

 1. if let : "si la boîte n'est pas vide, sors la valeur et utilise-la"
 if let lat = latitude {
     print("Latitude : \(lat)") // Ici "lat" est un vrai Double (plus un optionnel)
 } else {
     print("Aucune position")
 }

 2. ?. chaînage optionnel : "lis la suite seulement si la boîte n'est pas vide, sinon renvoie nil"
 let lat = selectedCoordinate?.latitude

 3. ?? valeur par défaut / nil-coalescing : "prends la valeur dans la boîte, ou celle-ci si elle est vide"
 let texte = nomOptionnel ?? "Inconnu"
 */
