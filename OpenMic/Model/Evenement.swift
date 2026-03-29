//
//  Evenement.swift
//  OpenMic
//
//  Created by Apprenant142 on 11/03/2026.
//

import Foundation

struct Evenement: Identifiable, Hashable {
    var id = UUID()
    let nom: String
    var photo: String
    var date: String
    var description: String
    var style: [StyleMusicaux]
    var lien: String
    var salle: Salle
    var status: Bool // true = A venir | false = passé
}
var evenements = [
    Evenement(nom: "Coeur De Pirate", photo: "coeurdepirate", date: "12/03/2026", description: """
Depuis déjà plus de 15 ans, Béatrice Martin fait de son alias Cœur de Pirate un incontournable de la chanson pop francophone autant qu’un allié des cœurs abîmés.
À la carrière fulgurante, elle séduit comme elle surprend – encore et toujours. Avec sa voix intime et affilée ainsi que quelque voile énigmatique la recouvrant,  l’autrice-compositrice-interprète élabore ses pièces avec un souci de joaillière, capable de morceaux subtils au piano aussi bien que d’envolées disco.
Cumulant une demi-douzaine d’albums célébrés qu’elle a présentés devant nombre de salles combles au Québec, en France et aux États-Unis, elle officie aussi, depuis 2021, en tant que présidente et directrice artistique de la maison de disques Bravo musique et talents.
""", style: [.pop, .variete], lien: "https://www.olympiahall.com/agenda/coeur-de-pirate/", salle: salles[0], status: false),
    
    Evenement(nom: "Boulevard Des Airs", photo: "boulevarddesairs", date: "12/12/2026", description: """
Boulevard des Airs (BDA) est un groupe de musique français aux sonorités éclectiques mêlant pop, folk, chanson et musiques actuelles. Les divers albums, tous autoproduits, rencontrent un succès notoire, portés par des collaborations et des titres phares tels que Cielo ciego, Emmène-moi, Je me dis que toi aussi, Bruxelles, ou encore Allez reste en duo avec Vianney.
""", style: [.variete, .hiphop], lien: "https://www.olympiahall.com/agenda/boulevard-des-airs/", salle: salles[0], status: true),
    
    Evenement(nom: "Alice Merton", photo: "alicemerton", date: "16/03/2026", description: """
Alice Merton est indéniablement devenue la fille sans racines. Née en Allemagne et élevée au Canada et en Angleterre, les chansons d'Alice parlent toujours de la célébration de la vie en tant que nomade et de l'établissement d'un foyer là où l'on veut qu'il soit. Depuis son premier album « No Roots », sorti en 2016, les deux dernières années pourraient remplir une carrière entière : Un milliard de streams, un Top 10 dans toute l'Europe, un concert à Coachella, 8x Platinum, US-Gold, et la sortie de deux albums studio MINT et S.I.D.E.S.
""", style: [.pop, .variete, .jazz], lien: "https://www.lamaroquinerie.fr/fr/agenda/view/2049/alice-merton/?of=0", salle: salles[1], status: false),
    
    Evenement(nom: "Rori", photo: "rori", date: "22/04/2026", description: """
AEG présente : RORI

Après les titres « Docteur », « Loser » ou plus récemment « Vérité » qui l’ont relevée au grand public, et des passages marquants sur les scènes des plus grands festivals (Rock En Seine, Printemps de Bourges, Dour…), RORI revient avec un nouveau live puissant et viscéral.

Son nouvel EP, "Miroir", à paraître le 19 septembre, marque un virage plus brut, plus affirmé, entre pop abrasive et tension rock. Une voix sans filtre, des textes à vif, une énergie à fleur de peau. Elle nous propose deux dates exceptionnelles pour découvrir cette nouvelle ère sur scène, à Bruxelles (La Madeleine) le 29 janvier et à Paris, à La Maroquinerie, le 17 février.

""", style: [.rock, .rap], lien: "https://www.lamaroquinerie.fr/fr/agenda/view/2200/rori/?of=34",salle: salles[1], status: false),
    
    Evenement(nom: "Olivia Stone + Vernis Rouge", photo: "vernisrouge", date: "20/03/2026", description: """
OLIVIA STONE À 18 ans, elle ose tout quitter pour suivre son ambition : devenir artiste. Une audace qui définit sa trajectoire.
VERNIS ROUGE est une autrice, compositrice et interprète franco-libanaise développe une esthétique à la fois élégante, frontale et intensément personnelle, où se mêlent romantisme moderne, ironie et énergie rock.
""", style: [.rap, .variete, .hiphop], lien: "https://hangar.ivry94.fr/186-13677/fiche/olivia-stone-vernis-rouge.htm", salle: salles[3], status: true)
]
