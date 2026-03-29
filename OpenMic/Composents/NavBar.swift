//
//  TabView.swift
//  OpenMic
//
//  Created by Apprenant142 on 11/03/2026.
//

import SwiftUI

struct NavBar: View {
    let profil : Profil
    
    var body: some View {
        TabView {
            Recherche(profil: profil).tabItem{ Label("Recherche", systemImage: "magnifyingglass.circle.fill")
            }
            Evenementslikes(profil: profil).tabItem{ Label("Likés", systemImage: "heart.circle.fill")
            }
            MonCompte(profil: profil)
                .tabItem{ Label("Compte", systemImage: "person.circle.fill")
            }
        }
    }
}

struct NavBar_Preview: PreviewProvider {
    static var previews: some View {
        NavBar(profil: profils[0])
    }
}
