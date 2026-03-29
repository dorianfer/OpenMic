//
//  ContentView.swift
//  OpenMic
//
//  Created by Apprenant142 on 11/03/2026.
//

import SwiftUI

struct DetailEvenement: View {
    let evenement: Evenement
    let profil: Profil
    let columns = [GridItem(.flexible(), spacing: 8), GridItem(.flexible(), spacing: 10), GridItem(.flexible(), spacing: 10)]
    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(gradient: Gradient(colors:[.purpleRain, .purpleRain, .myVioletFonce]), startPoint: .top, endPoint: .bottom).ignoresSafeArea()
                VStack {
                    ZStack {
                        Image(evenement.photo)
                            .resizable()
                            .scaledToFill()
                            .containerRelativeFrame(.horizontal)
                            .frame(maxWidth: .infinity)
                            .frame(height: 350, alignment: .top)
                            .clipped()
                            .position(x: 201, y: 175)
                         Like(profil: profil, evenement: evenement)
                            .font(.largeTitle)
                            .bold()
                            .foregroundStyle(.red)
                            .position(x: 350, y: 80)
                    }
                    .ignoresSafeArea(edges: .top)
                    ScrollView {
                        VStack {
                            
                            Text(evenement.nom)
                                .font(.system(size: 35, weight: .bold, design: .rounded))
                                .padding(10)
                                .background(Color.myrose)
                                .clipShape(RoundedRectangle(cornerRadius: 50))
                                .padding(.vertical, 10)
                            
                            VStack(alignment:.leading) {
                                Text("Styles musicales de l’événement :")
                                    .font(.title3)
                                    .fontWeight(.bold)
                                LazyVGrid(columns: columns, spacing: 10) {
                                    ForEach(evenement.style, id:\.self) { style in
                                        StyleList(StyleMusical: style, check: false)
                                    }
                                }.padding(.vertical)
                                HStack {
                                    Text("Salle :")
                                        .font(.title3)
                                        .fontWeight(.bold)
                                    NavigationLink {
                                        ProfilSalle(salle: evenement.salle, profil: profils[0])
                                    } label: {
                                        Text(evenement.salle.nom)
                                            .bold()
                                            .padding()
                                        Image(systemName: "chevron.right").foregroundStyle(.white)
                                            .padding(.trailing, 15)
                                    }
                                    .background(Color.gray.opacity(0.8))
                                    .clipShape(RoundedRectangle(cornerRadius: 50))
                                    .padding(.vertical, 10)

                                }
                                Text("Date de l’événement :")
                                    .font(.title3)
                                    .fontWeight(.bold)
                                    .padding(.vertical, 10)
                                
                                Text(evenement.date)
                                    .frame(maxWidth: .infinity, alignment: .leading).font(.system(size: 19))
                                
                                Text("Description de l’événement :")
                                    .font(.title3)
                                    .fontWeight(.bold)
                                    .padding(.vertical, 10)
                                
                                Text(evenement.description)
                                    .frame(maxWidth: .infinity, alignment: .leading).font(.system(size: 19))
                                    .padding(.vertical, 10)
                            }
                            Link(destination: URL(string: evenement.lien)!) {
                                Text("Redirection vers le site de l’évenement")
                                    .padding()
                                    .bold()
                                    .foregroundStyle(.white)
                                Image(systemName: "arrow.up.right.square")
                                    .padding(.trailing)
                                    .foregroundStyle(.white)
                            }
                            .background(Color.gray.opacity(0.8))
                            .clipShape(RoundedRectangle(cornerRadius: 50))
                            .padding(.vertical, 10)
                            
                        }.padding(.horizontal, 10)
                        
                    }
                    .foregroundStyle(.white)
                    .padding(.top, -105)
                }
            }
        }
    }
}

#Preview {
    DetailEvenement(evenement: evenements[0], profil: profils[0])
}
