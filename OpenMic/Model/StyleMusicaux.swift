//
//  StyleMusicaux.swift
//  OpenMic
//
//  Created by Apprenant142 on 11/03/2026.
//

import Foundation
import SwiftUI

enum StyleMusicaux: String, CaseIterable {
    case rap, hiphop, rock, pop, variete, jazz
    var color: Color {
        switch self {
        case .rap:
            return .orange
        case .hiphop:
            return .yellow
        case .rock:
            return .red
        case .pop:
            return .pink
        case .jazz:
            return .brown
        case .variete:
            return .blue
        }
    }
    var name: String {
        switch self {
        case .rap:
            return "Rap"
        case .hiphop:
            return "Hip Hop"
        case .rock:
            return "Rock"
        case .pop:
            return "Pop"
        case .jazz:
            return "Jazz"
        case .variete:
            return "Variété"
        }
    }
}
