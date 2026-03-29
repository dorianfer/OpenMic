//
//  Salle.swift
//  OpenMic
//
//  Created by Apprenant142 on 11/03/2026.
//

import Foundation

struct Salle: Identifiable, Hashable{
    let id = UUID()
    let nom: String
    let adresse: String
    var bio: String
    var photo: String
    var reseaux: [String]
    
    func eventsSalle(salle: Salle, events: [Evenement]) -> [Evenement] {
        var newListEvents: [Evenement] = []
        for event in events {
            if event.salle == salle {
                newListEvents.append(event)
            }
        }
        return newListEvents
    }
}

var salles = [
    Salle(nom: "L'Olympia", adresse: """
28 boulevard des Capucines
75009 Paris
""", bio: "L'Olympia est une salle de spectacle située 28, boulevard des Capucines, dans le 9ᵉ arrondissement de Paris. C'est le plus ancien music-hall de Paris encore en activité. La marque est la propriété du groupe Vivendi entre 2001 et 2024, puis du groupe Canal+ à partir de 2024.", photo: "olympia", reseaux: ["Facebook: https://www.facebook.com/olympiabrunocoquatrix", "Instagram: https://www.instagram.com/olympiahall/"]),
    Salle(nom: "La Maroquinerie", adresse: "23 RUE BOYER, 75020 PARIS", bio: "Reprise en 2003 par Asterios Group, La Maroquinerie est depuis 20 ans la salle de toutes les musiques indés sur Paris. Disposant d’un restaurant et d’une terrasse à ciel ouvert où il fait bon commencer la soirée, la Maroquinerie est un lieu de vie, d’échange et de convivialité. La salle d’une capacité de 495 personnes, disposée en arc de cercle et sur plusieurs niveaux, permet des expériences musicales au plus près des artistes, une immersion totale dans leurs univers.", photo: "maroquinerie", reseaux: ["Facebook: https://www.facebook.com/LaMaroquinerieParis", "Instagram: https://www.instagram.com/lamaroquinerie/"]),
    Salle(nom: "Salle Pleyel", adresse: "23 RUE BOYER, 75020 PARIS", bio: "Reprise en 2003 par Asterios Group, La Maroquinerie est depuis 20 ans la salle de toutes les musiques indés sur Paris. Disposant d’un restaurant et d’une terrasse à ciel ouvert où il fait bon commencer la soirée, la Maroquinerie est un lieu de vie, d’échange et de convivialité. La salle d’une capacité de 495 personnes, disposée en arc de cercle et sur plusieurs niveaux, permet des expériences musicales au plus près des artistes, une immersion totale dans leurs univers.", photo: "sallepleyel", reseaux: ["Facebook: https://www.facebook.com/sallepleyelparis/?locale=fr_FR", "Instagram: https://www.instagram.com/sallepleyel/"]),
    Salle(nom: "Le Hangar", adresse: "3/5 Rue Raspail, 94200 Ivry-sur-Seine", bio: """
    📍Ivry (94)
    🎶 2 salles de concert
    🎤 Studios de répétition
    🎧 1 studio
    🧑‍🏫 Cours de musique, lieu ressources
    ⬇️🔗 Billetterie & co
""", photo: "hangar", reseaux: ["Facebook: https://www.facebook.com/p/Le-Hangar-salle-de-concert-dIvry-sur-Seine-100063718505399/", "Instagram: https://www.instagram.com/lehangarivry/"])
]
