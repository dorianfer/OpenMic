//
//  profilSalle.swift
//  OpenMic
//
//  Created by Apprenant142 on 11/03/2026.
//

import SwiftUI

struct ProfilSalle: View {
    let salle: Salle
    let profil: Profil
    var body: some View {
            NavigationStack {
                ZStack{
                    LinearGradient(gradient: Gradient(colors:[.purpleRain, .purpleRain, .myVioletFonce]), startPoint: .top, endPoint: .bottom).ignoresSafeArea()
                ScrollView {
                    VStack {
                        
                        Image(salle.photo)
                            .resizable()
                            .scaledToFill()
                            .frame(minWidth: 0, maxWidth: 350)
                            .frame(height: 350)
                        
                        Text(salle.nom)
                            .font(.system(size: 35, weight: .bold, design: .rounded))
                            .padding(10)
                            .background(Color.myrose)
                            .clipShape(RoundedRectangle(cornerRadius: 50))
                            .padding(.vertical, 10)
                        
                        Text("Biographie")
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .font(.title)
                            .bold()
                            .padding(.vertical, 10)
                        
                        Text(salle.bio).frame(maxWidth: .infinity, alignment: .leading).font(.system(size: 18))
                        Text("Adresse").frame(maxWidth: .infinity, alignment: .leading)
                            .font(.title)
                            .bold()
                            .padding(.vertical, 10)
                        Text(salle.adresse).frame(maxWidth: .infinity, alignment: .leading).font(.system(size: 18))
                        if !salle.reseaux.isEmpty {
                            Text("Reseaux Sociaux").frame(maxWidth: .infinity, alignment: .leading)
                                .font(.title)
                                .bold()
                                .padding(.vertical, 10)
                            ForEach(salle.reseaux, id:\.self) { reseau in
                                Text(reseau).frame(maxWidth: .infinity, alignment: .leading).font(.system(size: 18))
                            }
                        }
                        
                    }
                    .padding(.horizontal, 15)
                    VStack {
                        
                        if !salle.eventsSalle(salle: salle, events: evenements).isEmpty {
                            Text("Prochains événements").frame(maxWidth: .infinity, alignment: .leading)
                                .font(.title)
                                .bold()
                                .padding(.vertical, 10)
                            ForEach(salle.eventsSalle(salle: salle, events: evenements), id:\.self) { evenement in
                                NavigationLink {
                                    DetailEvenement(evenement: evenement, profil: profil)
                                } label: {
                                    evenementliste(evenement: evenement, isNameSalle: false).padding(.vertical, 5).foregroundStyle(.black)
                                }
                            }
                        }
                    }
                    .padding(.horizontal, 15)
                    
                    Spacer()
                }
                .foregroundStyle(.white)
                .ignoresSafeArea(edges: .top)
            }
        }
        
    }
}

#Preview {
    ProfilSalle(salle: salles[0], profil: profils[0])
}
