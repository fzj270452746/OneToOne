//
//  RecordGioco.swift
//  OneToOne
//
//  Created by AI Assistant
//

import Foundation

// MARK: - Storico Partita (Game History Record)
struct StoricoPartita: Codable {
    let difficolta: LivelloDifficolta
    let punteggio: Int
    let durataSecondi: Int
    let numeroMosse: Int
    let istanteRegistrazione: Date
    
    var identificatore: String {
        return "\(difficolta.rawValue)-\(istanteRegistrazione.timeIntervalSince1970)"
    }
    
    // Compatibilità con API esistente
    var tempo: Int { return durataSecondi }
    var mosse: Int { return numeroMosse }
    var data: Date { return istanteRegistrazione }
    var id: String { return identificatore }
}

// MARK: - Impostazioni Utente (User Settings)
struct ImpostazioniUtente: Codable {
    var musicaAttiva: Bool
    var effettiSonoroAttivi: Bool
    var animazioniAttive: Bool
    var particelleAttive: Bool
    
    static let predefinite = ImpostazioniUtente(
        musicaAttiva: true,
        effettiSonoroAttivi: true,
        animazioniAttive: true,
        particelleAttive: true
    )
    
    // Compatibilità con API esistente
    var musicaAbilitata: Bool {
        get { return musicaAttiva }
        set { musicaAttiva = newValue }
    }
    
    var suoniAbilitati: Bool {
        get { return effettiSonoroAttivi }
        set { effettiSonoroAttivi = newValue }
    }
    
    var animazioniAbilitate: Bool {
        get { return animazioniAttive }
        set { animazioniAttive = newValue }
    }
    
    var particelleAbilitate: Bool {
        get { return particelleAttive }
        set { particelleAttive = newValue }
    }
    
    static var `default`: ImpostazioniUtente {
        return predefinite
    }
}

// Typealias for backward compatibility
typealias ImpostazioniGioco = ImpostazioniUtente

