//
//  Like.swift
//  OpenMic
//
//  Created by Apprenant142 on 17/03/2026.
//

import SwiftUI

struct Like: View {
    @State var profil: Profil
    let evenement: Evenement
    var body: some View {
        Button {
            if (profil.evenementlikes.contains(evenement)) {
                profil.evenementlikes = profil.evenementlikes.filter { $0 != evenement}
            } else {
                profil.evenementlikes.append(evenement)
            }
        } label: {
            Image(systemName: profil.evenementlikes.contains(evenement) ? "heart.fill" : "heart")
                .foregroundStyle(.red)
                .bold()
        }
    }
}

#Preview {
    Like(profil: profils[0], evenement: evenements[1])
}
