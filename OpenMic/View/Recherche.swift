//
//  Recherche.swift
//  OpenMic
//
//  Created by Apprenant 130 on 11/03/2026.
//

import SwiftUI

struct Recherche: View {
    let profil: Profil
    @State private var date = Date()
    @State private var searchText = ""
    @State private var selectedStyle: StyleMusicaux = .rap
    @State private var path = NavigationPath()
    @State private var location: String = "Paris"
    let columns = [GridItem(.flexible(), spacing: 0), GridItem(.flexible(), spacing: 0), GridItem(.flexible(), spacing: 0)]
    
    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(gradient: Gradient(colors:[.purpleRain, .purpleRain, .myVioletFonce]), startPoint: .top, endPoint: .bottom).ignoresSafeArea()
                VStack {
                    HStack {
                        VStack {
                            Text ("Prochains")
                                .font(.largeTitle)
                                .fontWeight(.bold)
                                .frame(maxWidth: .infinity, alignment: .init(horizontal: .leading, vertical: .center))
                                .padding(.horizontal, 20)
                            
                            Text ("Concerts")
                                .font(.largeTitle)
                                .fontWeight(.bold)
                                .frame(maxWidth: .infinity, alignment: .init(horizontal: .leading, vertical: .center))
                                .padding(.horizontal, 20)
                        }
                        
                    }.padding(.trailing)
                    ScrollView {
                        VStack {
                            
                            DatePicker (
                                "Start Date",
                                selection: $date,
                                displayedComponents: [.date]
                            )
                            .datePickerStyle(.graphical)
                            .padding(5)
                            .colorScheme(ColorScheme.dark)
                            .colorMultiply(.white)
                            
                            HStack {
                                Button {} label: {
                                    Image(systemName: "mappin.circle")
                                        .font(.system(size:30))
                                        .padding(.horizontal, 20)
                                    
                                }
                                
                                ZStack {
                                    TextField("localisation", text: $location)
                                        .foregroundStyle(Color.black)
                                    Image(systemName: "magnifyingglass").frame(maxWidth: .infinity, alignment: .trailing)
                                        .padding(15)
                                        .foregroundStyle(Color.grisEvenement)
                                }
                                .textFieldStyle(.roundedBorder)
                            }
                            .padding(20)
                            LazyVGrid(columns: columns, spacing: 15) {
                            ForEach(StyleMusicaux.allCases, id: \.self) { style in
                                Button {
                                    selectedStyle = style
                                } label: {
                                    StyleList(StyleMusical: style, check: selectedStyle == style ? true : false)
                                }
                            }
                    }
                }
                            Spacer(minLength:40)
                                    
                            ForEach(evenements, id:\.self) { evenement in
                                if evenement.style
                                    .contains(selectedStyle) {
                                ZStack {
                                    Rectangle()
                                        .foregroundStyle(.gray)
                                        .cornerRadius(20)
                                        .opacity(0.25)
                                    VStack(spacing: 15) {
                                        HStack {
                                            Spacer()
                                            Image(evenement.salle.photo)
                                                .resizable()
                                                .frame(width:200, height:100,
                                                       alignment:.center )
                                            Spacer()
                                        }
                                                Text(evenement.salle.nom)
                                                Text(evenement.salle.adresse)
                                            
                                            HStack{
                                                Like(profil: profil, evenement: evenement)
                                                    .font(.system(size: 25))
                                                NavigationLink{
                                                    DetailEvenement(evenement: evenement, profil: profil)
                                                } label: {
                                                    evenementliste(evenement: evenement, isNameSalle: false).foregroundStyle(.black)
                                                                
                                                }
                                                        
                                            }.padding(.horizontal)
                                    }.padding()
                                }.padding()
                                }
                                
                            }
                        }
                    }
                }
                .foregroundStyle(Color.white)
                }
                    
            }
        }

#Preview {
    Recherche(profil: profils[0])
         }
