import SwiftUI

struct Evenementslikes: View {
    
    @State var profil: Profil
    @State private var selectedSegment = "Avenir"
    
    var body: some View {
        NavigationStack {
            ZStack {
          
                LinearGradient(
                    gradient: Gradient(colors: [.purpleRain, .purpleRain, .myVioletFonce]),
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()
                
                VStack {
                   
                    Text("Événements likés")
                        .bold()
                        .font(.largeTitle)
                        .foregroundStyle(.white)
                        .padding(.top)
                    
               
                    Picker("", selection: $selectedSegment) {
                        Text("À venir").tag("Avenir")
                        Text("Passé").tag("Passé")
                    }
                    .pickerStyle(.segmented)
                    .padding(.horizontal)
                    .colorScheme(.dark)
                    
            
                    ScrollView {
                        VStack(spacing: 25) {
                            ForEach(profil.evenementlikes) { evenement in
                              
                                if (selectedSegment == "Avenir" && evenement.status) ||
                                   (selectedSegment == "Passé" && !evenement.status) {
                                    
                                    VStack(spacing: 10) {
                                   
                                        Text(evenement.date)
                                            .font(.largeTitle)
                                            .foregroundStyle(.white)
                                        
                                     
                                        Image(evenement.photo)
                                            .resizable()
                                            .scaledToFit()
                                            .frame(maxHeight: 200)
                                            .cornerRadius(15)
                                        
                                       
                                        HStack {
                                            Like(profil: profil, evenement: evenement)
                                                .font(.system(size: 25))
                                            
                                            Spacer()
                                            
                                            NavigationLink {
                                                DetailEvenement(evenement: evenement, profil: profil)
                                            } label: {
                                                evenementliste(
                                                    evenement: evenement,
                                                    isNameSalle: true
                                                )
                                                .foregroundStyle(.white)
                                            }
                                        }
                                        .frame(maxWidth: .infinity)
                                        .padding(.horizontal)
                                        
                                    }
                                    .padding()
                                    .background(
                                        RoundedRectangle(cornerRadius: 20)
                                            .fill(Color.gray.opacity(0.25))
                                    )
                                    .padding(.horizontal)
                                }
                            }
                        }
                        .padding(.vertical)
                    }
                    
                    Spacer()
                }
            }
        }
    }
}

#Preview {
    Evenementslikes(profil: profils[0])
}
