//
//  SwiftUIView.swift
//  OpenMic
//
//  Created by Matthias Hadji on 11/03/2026.
//

import SwiftUI

struct MonCompte: View {
    let profil : Profil
    let columns = [GridItem(.flexible(), spacing: 8), GridItem(.flexible(), spacing: 10), GridItem(.flexible(), spacing: 10)]
    var body: some View {
        VStack{
            ZStack {
                LinearGradient(gradient: Gradient(colors: [.purple,.cyan]), startPoint: .top, endPoint: .bottom)
                    .frame(height: 250)
                    .ignoresSafeArea()
                HStack{
                    Image(profil.photo)
                        .resizable().scaledToFill().frame(width: 100, height: 150)
                        .clipShape(Circle())
                    Text(profil.pseudo)
                        .bold()
                        .font(.title)
                        .foregroundColor(.black)
                        .padding(.horizontal)
                }
                .padding(.horizontal)
                .padding(.bottom, 100)
            }
            ZStack {
                LinearGradient(gradient: Gradient(colors:[.purpleRain, .purpleRain, .myVioletFonce]), startPoint: .top, endPoint: .bottom).ignoresSafeArea()
                ScrollView {
                    VStack {
                        
                        Text("Préférences musicales")
                            .frame(maxWidth: 300, alignment: .center)
                            .font(.system(size:24))
                            .bold()
                            .safeAreaPadding(18)
                            .background(Color.gray.opacity(0.35))
                            .cornerRadius(60)
                        LazyVGrid(columns: columns, spacing: 10) {
                            ForEach(profil.style, id: \.self) { style in
                                
                                StyleList(StyleMusical: style, check: true)
                                
                            }
                        }.padding(25)
                        
                        
                        Text("Localisation")
                            .frame(maxWidth: 300, alignment: .center)
                            .font(.system(size:24))
                            .bold()
                            .safeAreaPadding(18)
                            .background(Color.gray.opacity(0.35))
                            .cornerRadius(60)
                            .padding(.bottom)
                        
                        Text(profil.ville)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .font(.system(size:18))
                            .padding(20)
                            .bold()
                        
                        
                        
                        Button{
                            
                            
                            
                        } label: {
                            
                            Text("Paramètres")
                            
                                .frame(maxWidth: 300, alignment: .center)
                                .font(.system(size:24))
                                .bold()
                            
                                .cornerRadius(60)
                                .padding(12)
                            
                            
                            Image(systemName: "pencil.circle.fill" )
                                .font(.system(size: 20))
                        }
                        .padding(.horizontal, 15)
                        
                        .background(Color.gray.opacity(0.7))
                        .cornerRadius(60)
                        .frame(maxWidth: 210, alignment: .center)
                    }
                    
                }
                .foregroundStyle(.white)
                .padding(.top)
            }
            .padding(.top, -70)
        }
    }

}


#Preview {
    MonCompte(profil: profils[0])
}
