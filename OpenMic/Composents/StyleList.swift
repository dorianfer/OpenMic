//
//  StyleList.swift
//  OpenMic
//
//  Created by Apprenant 130 on 12/03/2026.
//

import SwiftUI

struct StyleList: View {
    let StyleMusical: StyleMusicaux
    var check: Bool
    var body: some View {
        HStack(spacing: 10) {
            Text(StyleMusical.name).font(.headline)
            if check {
                Image(systemName: "checkmark").font(.title3).transition(.scale.combined(with: .opacity))
            }
        }.padding(.horizontal, 15)
        .padding(.vertical, 12)
        .background(StyleMusical.color)
        .clipShape(Capsule())
        .foregroundStyle(.white)
    }
}

#Preview {
    StyleList(StyleMusical: .rap, check: false)
}
