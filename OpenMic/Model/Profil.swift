//
//  Profil.swift
//  OpenMic
//
//  Created by Apprenant142 on 11/03/2026.
//

import Foundation

struct Profil : Hashable {
    var id = UUID()
    let nom: String
    let prenom: String
    var ville: String
    var pseudo: String
    var photo: String
    var style: [StyleMusicaux]
    var evenementlikes: [Evenement]
}

var profils = [
    Profil(nom: "NoLastName", prenom:"Matthias" , ville: "Paris 75", pseudo: "OasisTropical92", photo: "palmier", style: [.rap, .pop, .hiphop, .jazz], evenementlikes: [evenements[0], evenements[1]])
]
