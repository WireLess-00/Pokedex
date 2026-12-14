//
//  SplashScreenView.swift
//  PokedexV4
//
//  Created by Apprenant 102 on 13/12/2026.
//

import SwiftUI
import SwiftData

struct SplashScreenView: View {
    @State private var isActive = false

    var body: some View {
        if isActive {
            MainTabView()
        } else {
            ZStack {
                Color.background
                    .ignoresSafeArea()

                VStack(spacing: 12) {
                    Image("pokedexLogo")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 140, height: 140)

                    Image("pokedexName")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 200)
                }
            }
            .onAppear {
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                    isActive = true
                }
            }
        }
    }
}

#Preview {
    SplashScreenView()
        .environment(PokedexViewModel())
        .modelContainer(for: PokemonModel.self, inMemory: true)
}
