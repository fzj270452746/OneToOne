//
//  ModelloTessera.swift
//  OneToOne
//
//  Created by AI Assistant - Refactored
//

import UIKit

// MARK: - Protocolli Base

/// Protocollo per elementi identificabili univocamente
protocol ElementoIdentificabile {
    var identificatore: String { get }
    func corrispondeA(_ altro: ElementoIdentificabile) -> Bool
}

/// Protocollo per elementi con valore numerico
protocol ElementoValutabile {
    var valorePrincipale: Int { get }
    func verificaValidita() -> Bool
}

/// Protocollo per elementi con stato
protocol ElementoConStato {
    var statoCorrente: StatoElemento { get set }
    mutating func cambiaStato(_ nuovoStato: StatoElemento)
    func puo(transizionareA nuovoStato: StatoElemento) -> Bool
}

// MARK: - Enumerazioni Base

enum StatoElemento: Codable {
    case disponibile
    case attivo
    case occupato
    case rimosso
}

enum CategoriaElemento: String, Codable {
    case ytsau = "Ytsau"
    case beork = "Beork"
    case nkayz = "Nkayz"
    case poreg = "Poreg"
    
    static var categoriePrincipali: [CategoriaElemento] {
        return [.ytsau, .beork, .nkayz]
    }
    
    var attributiVisivi: AttributiVisivi {
        switch self {
        case .ytsau: return AttributiVisivi(
            nome: "Dots",
            tintaPrimaria: CombinazioneCromatica(r: 0.2, g: 0.6, b: 0.8),
            tintaSecondaria: CombinazioneCromatica(r: 0.15, g: 0.5, b: 0.7)
        )
        case .beork: return AttributiVisivi(
            nome: "Characters",
            tintaPrimaria: CombinazioneCromatica(r: 0.8, g: 0.3, b: 0.3),
            tintaSecondaria: CombinazioneCromatica(r: 0.7, g: 0.2, b: 0.2)
        )
        case .nkayz: return AttributiVisivi(
            nome: "Bamboo",
            tintaPrimaria: CombinazioneCromatica(r: 0.3, g: 0.7, b: 0.4),
            tintaSecondaria: CombinazioneCromatica(r: 0.2, g: 0.6, b: 0.3)
        )
        case .poreg: return AttributiVisivi(
            nome: "Special",
            tintaPrimaria: CombinazioneCromatica(r: 0.9, g: 0.7, b: 0.2),
            tintaSecondaria: CombinazioneCromatica(r: 0.8, g: 0.6, b: 0.1)
        )
        }
    }
    
    // Compatibilità con API esistente
    var coloreBase: UIColor {
        return attributiVisivi.tintaPrimaria.inUIColor()
    }
    
    var nomeLocalizzato: String {
        return attributiVisivi.nome
    }
}

struct CombinazioneCromatica: Codable {
    let r: CGFloat
    let g: CGFloat
    let b: CGFloat
    let a: CGFloat
    
    init(r: CGFloat, g: CGFloat, b: CGFloat, a: CGFloat = 1.0) {
        self.r = r
        self.g = g
        self.b = b
        self.a = a
    }
    
    func inUIColor() -> UIColor {
        return UIColor(red: r, green: g, blue: b, alpha: a)
    }
}

struct AttributiVisivi {
    let nome: String
    let tintaPrimaria: CombinazioneCromatica
    let tintaSecondaria: CombinazioneCromatica
}

// MARK: - Modello Tessera Refactored

struct ModelloTessera: Codable, Equatable {
    let id: String
    private let valore: Int
    private let categoria: CategoriaElemento
    private var stato: StatoElemento
    
    init(valore: Int, categoria: CategoriaElemento) {
        self.id = UUID().uuidString
        self.valore = valore
        self.categoria = categoria
        self.stato = .disponibile
    }
    
    // Inizializzatore per compatibilità con API esistente
    init(id: String, numero: Int, tipo: CategoriaElemento, selezionata: Bool, usata: Bool) {
        self.id = id
        self.valore = numero
        self.categoria = tipo
        
        if usata {
            self.stato = .occupato
        } else if selezionata {
            self.stato = .attivo
        } else {
            self.stato = .disponibile
        }
    }
    
    private init(id: String, valore: Int, categoria: CategoriaElemento, stato: StatoElemento) {
        self.id = id
        self.valore = valore
        self.categoria = categoria
        self.stato = stato
    }
    
    static func == (lhs: ModelloTessera, rhs: ModelloTessera) -> Bool {
        return lhs.id == rhs.id
    }
}

// MARK: - Conformità ai Protocolli

extension ModelloTessera: ElementoIdentificabile {
    var identificatore: String { return id }
    
    func corrispondeA(_ altro: ElementoIdentificabile) -> Bool {
        guard let altraTessera = altro as? ModelloTessera else { return false }
        return self.id == altraTessera.id
    }
}

extension ModelloTessera: ElementoValutabile {
    var valorePrincipale: Int { return valore }
    
    func verificaValidita() -> Bool {
        return (1...9).contains(valore)
    }
}

extension ModelloTessera: ElementoConStato {
    var statoCorrente: StatoElemento {
        get { return stato }
        set { stato = newValue }
    }
    
    mutating func cambiaStato(_ nuovoStato: StatoElemento) {
        guard puo(transizionareA: nuovoStato) else { return }
        stato = nuovoStato
    }
    
    func puo(transizionareA nuovoStato: StatoElemento) -> Bool {
        switch (stato, nuovoStato) {
        case (.disponibile, .attivo), (.disponibile, .occupato):
            return true
        case (.attivo, .disponibile), (.attivo, .occupato):
            return true
        case (.occupato, .rimosso):
            return true
        default:
            return false
        }
    }
}

// MARK: - Accessori e Utilità

extension ModelloTessera {
    var numero: Int { return valore }
    var tipo: CategoriaElemento { return categoria }
    
    var selezionata: Bool {
        return stato == .attivo
    }
    
    var usata: Bool {
        return stato == .occupato || stato == .rimosso
    }
    
    mutating func contrassegnaOccupato() {
        stato = .occupato
    }
    
    mutating func contrassegnaRimosso() {
        stato = .rimosso
    }
    
    mutating func contrassegnaAttivo() {
        stato = .attivo
    }
    
    mutating func contrassegnaDisponibile() {
        stato = .disponibile
    }
    
    var nomeImmagine: String {
        return "\(categoria.rawValue)-\(valore)"
    }
    
    func ottieniAttributiVisivi() -> AttributiVisivi {
        return categoria.attributiVisivi
    }
    
    mutating func segnaUsata() {
        cambiaStato(.occupato)
    }
    
    mutating func seleziona() {
        cambiaStato(.attivo)
    }
    
    mutating func deseleziona() {
        cambiaStato(.disponibile)
    }
    
    func copia(conStato nuovoStato: StatoElemento) -> ModelloTessera {
        return ModelloTessera(id: self.id, valore: self.valore, categoria: self.categoria, stato: nuovoStato)
    }
}

// MARK: - Livello Difficolta Refactored

enum LivelloDifficolta: String, Codable {
    case facile = "Easy"
    case medio = "Medium"
    case difficile = "Hard"
    
    var parametriGriglia: ParametriGriglia {
        switch self {
        case .facile: return ParametriGriglia(
            righe: 4, colonne: 4,
            obiettiviRichiesti: 5,
            intervallo: 1...9
        )
        case .medio: return ParametriGriglia(
            righe: 5, colonne: 5,
            obiettiviRichiesti: 7,
            intervallo: 1...9
        )
        case .difficile: return ParametriGriglia(
            righe: 6, colonne: 6,
            obiettiviRichiesti: 9,
            intervallo: 1...9
        )
        }
    }
    
    var colore: UIColor {
        return parametriGriglia.schema.cromaticaPrimaria.inUIColor()
    }
    
    // Compatibilità con codice esistente
    var numeroTessereTarget: Int { return parametriGriglia.obiettiviRichiesti }
    var dimensioneGriglia: Int { return parametriGriglia.righe }
    var numeroTotaleTessere: Int { return parametriGriglia.capacitaTotale }
}

struct ParametriGriglia {
    let righe: Int
    let colonne: Int
    let obiettiviRichiesti: Int
    let intervallo: ClosedRange<Int>
    
    var capacitaTotale: Int {
        return righe * colonne
    }
    
    var schema: SchemaVisivo {
        switch righe {
        case 4: return SchemaVisivo(
            cromaticaPrimaria: CombinazioneCromatica(r: 0.4, g: 0.8, b: 0.4),
            cromaticaSecondaria: CombinazioneCromatica(r: 0.3, g: 0.7, b: 0.3)
        )
        case 5: return SchemaVisivo(
            cromaticaPrimaria: CombinazioneCromatica(r: 1.0, g: 0.7, b: 0.0),
            cromaticaSecondaria: CombinazioneCromatica(r: 0.9, g: 0.6, b: 0.0)
        )
        default: return SchemaVisivo(
            cromaticaPrimaria: CombinazioneCromatica(r: 0.9, g: 0.3, b: 0.3),
            cromaticaSecondaria: CombinazioneCromatica(r: 0.8, g: 0.2, b: 0.2)
        )
        }
    }
}

struct SchemaVisivo {
    let cromaticaPrimaria: CombinazioneCromatica
    let cromaticaSecondaria: CombinazioneCromatica
}

// MARK: - Type Alias per Compatibilità
typealias TipoTessera = CategoriaElemento

