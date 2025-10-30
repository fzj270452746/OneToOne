//
//  GestoreArchivio.swift
//  OneToOne
//
//  Created by AI Assistant
//

import Foundation

// MARK: - Type Alias for Compatibility
typealias GestoreStorage = GestoreArchivio

// MARK: - Gestore Archivio (Storage Manager)
class GestoreArchivio {
    static let condiviso = GestoreArchivio()
    
    private let chiavePunteggioFacile = "punteggio_facile"
    private let chiavePunteggioMedio = "punteggio_medio"
    private let chiavePunteggioDifficile = "punteggio_difficile"
    
    private let chiaveClassificaFacile = "classifica_facile"
    private let chiaveClassificaMedio = "classifica_medio"
    private let chiaveClassificaDifficile = "classifica_difficile"
    
    private let chiaveLevelFacile = "level_facile"
    private let chiaveLevelMedio = "level_medio"
    private let chiaveLevelDifficile = "level_difficile"
    
    private init() {}
    
    // MARK: - Salvataggio Punteggio
    func salvaPunteggio(_ livello: Int, perDifficolta difficolta: LivelloDifficolta) {
        let chiave = chiavePer(difficolta: difficolta)
        let punteggioCorrente = ottieniPunteggio(perDifficolta: difficolta)
        
        if livello > punteggioCorrente {
            UserDefaults.standard.set(livello, forKey: chiave)
            aggiornaClassifica(livello: livello, difficolta: difficolta)
        }
    }
    
    func ottieniPunteggio(perDifficolta difficolta: LivelloDifficolta) -> Int {
        let chiave = chiavePer(difficolta: difficolta)
        return UserDefaults.standard.integer(forKey: chiave)
    }
    
    private func chiavePer(difficolta: LivelloDifficolta) -> String {
        switch difficolta {
        case .facile: return chiavePunteggioFacile
        case .medio: return chiavePunteggioMedio
        case .difficile: return chiavePunteggioDifficile
        }
    }
    
    // MARK: - Gestione Classifica
    func aggiornaClassifica(livello: Int, difficolta: LivelloDifficolta) {
        let chiave = chiaveClassificaPer(difficolta: difficolta)
        var classifica = ottieniClassifica(perDifficolta: difficolta)
        
        let nuovoRecord = RecordClassifica(
            livello: livello,
            data: Date(),
            identificatore: UUID().uuidString
        )
        
        classifica.append(nuovoRecord)
        classifica.sort { $0.livello > $1.livello }
        
        // Mantieni solo i top 10
        if classifica.count > 10 {
            classifica = Array(classifica.prefix(10))
        }
        
        if let dati = try? JSONEncoder().encode(classifica) {
            UserDefaults.standard.set(dati, forKey: chiave)
        }
    }
    
    func ottieniClassifica(perDifficolta difficolta: LivelloDifficolta) -> [RecordClassifica] {
        let chiave = chiaveClassificaPer(difficolta: difficolta)
        guard let dati = UserDefaults.standard.data(forKey: chiave),
              let classifica = try? JSONDecoder().decode([RecordClassifica].self, from: dati) else {
            return []
        }
        return classifica
    }
    
    private func chiaveClassificaPer(difficolta: LivelloDifficolta) -> String {
        switch difficolta {
        case .facile: return chiaveClassificaFacile
        case .medio: return chiaveClassificaMedio
        case .difficile: return chiaveClassificaDifficile
        }
    }
    
    // MARK: - Gestione Record
    func salvaRecord(_ record: StoricoPartita) {
        var records = ottieniRecord(perDifficolta: record.difficolta)
        records.append(record)
        records.sort { $0.punteggio > $1.punteggio }
        
        // Mantieni solo i top 20
        if records.count > 20 {
            records = Array(records.prefix(20))
        }
        
        let chiave = "records_\(record.difficolta.rawValue)"
        if let dati = try? JSONEncoder().encode(records) {
            UserDefaults.standard.set(dati, forKey: chiave)
        }
    }
    
    func ottieniRecord(perDifficolta difficolta: LivelloDifficolta) -> [StoricoPartita] {
        let chiave = "records_\(difficolta.rawValue)"
        guard let dati = UserDefaults.standard.data(forKey: chiave),
              let records = try? JSONDecoder().decode([StoricoPartita].self, from: dati) else {
            return []
        }
        return records
    }
    
    // MARK: - Gestione Impostazioni
    func salvaImpostazioni(_ impostazioni: ImpostazioniUtente) {
        if let dati = try? JSONEncoder().encode(impostazioni) {
            UserDefaults.standard.set(dati, forKey: "impostazioni_gioco")
        }
    }
    
    func ottieniImpostazioni() -> ImpostazioniUtente {
        guard let dati = UserDefaults.standard.data(forKey: "impostazioni_gioco"),
              let impostazioni = try? JSONDecoder().decode(ImpostazioniUtente.self, from: dati) else {
            return .predefinite
        }
        return impostazioni
    }
    
    // MARK: - Gestione Level
    func salvaLevel(_ level: Int, perDifficolta difficolta: LivelloDifficolta) {
        let chiave = chiaveLevelPer(difficolta: difficolta)
        UserDefaults.standard.set(level, forKey: chiave)
        
        // 同时更新排行榜
        aggiornaClassifica(livello: level, difficolta: difficolta)
    }
    
    func caricaLevel(perDifficolta difficolta: LivelloDifficolta) -> Int? {
        let chiave = chiaveLevelPer(difficolta: difficolta)
        let level = UserDefaults.standard.integer(forKey: chiave)
        return level > 0 ? level : nil
    }
    
    private func chiaveLevelPer(difficolta: LivelloDifficolta) -> String {
        switch difficolta {
        case .facile: return chiaveLevelFacile
        case .medio: return chiaveLevelMedio
        case .difficile: return chiaveLevelDifficile
        }
    }
    
    // MARK: - Reset
    func resettaTuttiIDati() {
        let domini = Bundle.main.bundleIdentifier!
        UserDefaults.standard.removePersistentDomain(forName: domini)
    }
    
    func ripristinaTutto() {
        resettaTuttiIDati()
        // Reimposta impostazioni predefinite
        salvaImpostazioni(.default)
    }
}

// MARK: - Record Classifica (Leaderboard Record)
struct RecordClassifica: Codable {
    let livello: Int
    let data: Date
    let identificatore: String
}

