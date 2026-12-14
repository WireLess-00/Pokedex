//
//  PokemonSamples.swift
//  ExercicePokemonV2
//
//  Created by Apprenant 102 on 01/12/2026.
//

import Foundation

// Fonction qui fabrique 12 nouveaux objets PokemonModel à chaque appel
func makeSamplePokemons() -> [PokemonModel] {
    return [
        PokemonModel(
            name: "Bulbizarre",
            height: 70,
            weight: 6.9,
            types: [.grass, .poison],
            imageLink: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/home/shiny/1.png",
            presentation: "Il porte dès la naissance une graine sur son dos qui grandit au fil du temps. Elle absorbe les rayons du soleil pour lui fournir l'énergie nécessaire à sa croissance.",
            latitude: 43.5955, // Jardin des Plantes
            longitude: 1.4510
        ),
        PokemonModel(
            name: "Salamèche",
            height: 60,
            weight: 8.5,
            types: [.fire],
            imageLink: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/home/shiny/4.png",
            presentation: "La flamme au bout de sa queue reflète sa santé et ses émotions. Elle brûle faiblement s'il est fatigué, mais devient vive et intense lorsqu'il est en pleine forme ou en colère.",
            latitude: 43.6044, // Place du Capitole
            longitude: 1.4436
        ),
        PokemonModel(
            name: "Carapuce",
            height: 50,
            weight: 9.0,
            types: [.water],
            imageLink: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/home/shiny/7.png",
            presentation: "Sa carapace lisse et arrondie réduit la résistance dans l'eau, ce qui lui permet de nager très vite. En cas de danger, il s'y rétracte et projette de puissants jets d'eau.",
            latitude: 43.5994, // Quai de la Daurade
            longitude: 1.4408
        ),
        PokemonModel(
            name: "Chenipan",
            height: 30,
            weight: 2.9,
            types: [.bug],
            imageLink: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/home/shiny/10.png",
            presentation: "Pour se protéger des prédateurs, il libère une odeur nauséabonde par les antennes rouges sur sa tête. Il dévore d'immenses quantités de feuilles avant d'évoluer.",
            latitude: 43.5767, // Parc de la Reynerie
            longitude: 1.4044
        ),
        PokemonModel(
            name: "Coconfort",
            height: 60,
            weight: 10,
            types: [.bug, .poison],
            imageLink: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/home/shiny/14.png",
            presentation: "Presque incapable de se déplacer, il s'accroche aux arbres en attendant son évolution. Sa coquille durcit progressivement tandis que son corps se transforme à l'intérieur.",
            latitude: 43.6108, // Jardin Compans-Caffarelli
            longitude: 1.4375
        ),
        PokemonModel(
            name: "Roucool",
            height: 30,
            weight: 1.8,
            types: [.normal, .flying],
            imageLink: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/home/shiny/16.png",
            presentation: "De nature docile, il préfère éviter les combats en battant des ailes pour soulever des nuages de poussière. Son sens de l'orientation infaillible lui permet de toujours retrouver son nid.",
            latitude: 43.5936, // Prairie des Filtres
            longitude: 1.4342
        ),
        PokemonModel(
            name: "Rattata",
            height: 30,
            weight: 3.5,
            types: [.normal],
            imageLink: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/home/shiny/19.png",
            presentation: "Vivant et très prudent, il s'adapte à n'importe quel environnement pour survivre. Ses incisives poussent en continu, l'obligeant à ronger des objets durs en permanence.",
            latitude: 43.5919, // Quartier Saint-Michel
            longitude: 1.4458
        ),
        PokemonModel(
            name: "Pikachu",
            height: 40,
            weight: 6,
            types: [.electric],
            imageLink: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/home/shiny/25.png",
            presentation: "Il stocke de l'électricité dans les poches rouges de ses joues. Lorsqu'il est menacé ou excité, il libère de puissantes décharges électriques.",
            latitude: 43.5865, // Cité de l'Espace
            longitude: 1.4936
        ),
        PokemonModel(
            name: "Mélofée",
            height: 60,
            weight: 7.5,
            types: [.fairy],
            imageLink: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/home/shiny/35.png",
            presentation: "Très rare et timide, il apparaît surtout les nuits de pleine lune. Il accumule la lumière lunaire dans ses ailes pour pouvoir flotter légèrement dans les airs.",
            latitude: 43.6119, // Observatoire de Jolimont
            longitude: 1.4631
        ),
        PokemonModel(
            name: "Goupix",
            height: 60,
            weight: 9.9,
            types: [.fire],
            imageLink: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/home/shiny/37.png",
            presentation: "Il naît avec une seule queue blanche qui se divise en six magnifiques queues flamboyantes à mesure qu'il grandit. Une flamme brûle en permanence au fond de son corps.",
            latitude: 43.6019, // Pont Saint-Pierre
            longitude: 1.4347
        ),
        PokemonModel(
            name: "Rondoudou",
            height: 50,
            weight: 5.5,
            types: [.normal, .fairy],
            imageLink: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/home/shiny/39.png",
            presentation: "Il gonfle ses poumons pour chanter une berceuse douce et envoûtante qui endort quiconque l'écoute. Il gonfle ses joues de colère si son public s'endort avant la fin.",
            latitude: 43.6061, // Halle aux Grains
            longitude: 1.4547
        ),
        PokemonModel(
            name: "Miaouss",
            height: 40,
            weight: 4.2,
            types: [.normal],
            imageLink: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/home/shiny/52.png",
            presentation: "Fasciné par tout ce qui brille, il passe ses nuits à arpenter les rues à la recherche de pièces de monnaie. La pièce dorée sur son front scintille lorsqu'il utilise ses attaques.",
            latitude: 43.6056, // Place Wilson
            longitude: 1.4478
        )
    ]
}
