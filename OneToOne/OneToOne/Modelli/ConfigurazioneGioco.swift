//
//  ConfigurazioneGioco.swift
//  OneToOne
//
//  Created by AI Assistant
//

import Foundation

// MARK: - Configurazione Gioco (Game Configuration)
struct ConfigurazioneGioco {
    let numeroTarget: Int
    let numeroRighe: Int
    let numeroColonne: Int
    let intervalloValori: ClosedRange<Int>
    
    static func per(difficolta: LivelloDifficolta) -> ConfigurazioneGioco {
        switch difficolta {
        case .facile:
            return ConfigurazioneGioco(
                numeroTarget: 5,  // 5个目标数字
                numeroRighe: 4,    // 4x4 Grid
                numeroColonne: 4,
                intervalloValori: 1...9  // 数字范围1-9
            )
        case .medio:
            return ConfigurazioneGioco(
                numeroTarget: 7,  // 7个目标数字
                numeroRighe: 5,    // 5x5 Grid
                numeroColonne: 5,
                intervalloValori: 1...9  // 数字范围1-9
            )
        case .difficile:
            return ConfigurazioneGioco(
                numeroTarget: 9,  // 9个目标数字
                numeroRighe: 6,    // 6x6 Grid
                numeroColonne: 6,
                intervalloValori: 1...9  // 数字范围1-9
            )
        }
    }
}

