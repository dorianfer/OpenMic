//
//  EvenementListe.swift
//  OpenMic
//
//  Created by Apprenant142 on 12/03/2026.
//

import SwiftUI

struct evenementliste: View {
    let evenement: Evenement
    let isNameSalle: Bool
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 25)
                .fill(Color.indigoElec.opacity(0.5))
                .frame(height: 70)
            HStack {
                Text(evenement.nom).bold()
                Spacer()
                if isNameSalle {
                    Text(evenement.salle.nom)
                } else {
                    Text(evenement.date)
                }
                Image(systemName: "chevron.right")
            }.padding(.horizontal)
        }.foregroundStyle(.white)


    }
}

#Preview {
    evenementliste(evenement: evenements[0], isNameSalle: true)
}
