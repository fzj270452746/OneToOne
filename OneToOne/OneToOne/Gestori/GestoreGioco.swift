//
//  GestoreGioco.swift
//  OneToOne
//
//  Created by AI Assistant
//

import Foundation

// MARK: - Gestore Gioco Delegate
protocol GestoreGiocoDelegate: AnyObject {
    func tesseraSelezionataCorretta(tessera: ModelloTessera, posizione: Int)
    func tesseraSelezionataErrata(motivo: String)
    func giocoCompletato()
    func giocoFallito(motivo: String)
    func punteggioAggiornato()
    func levelAggiornato()
}

// MARK: - Gestore Gioco (Game Manager)
class GestoreGioco {
    
    weak var delegato: GestoreGiocoDelegate?
    
    private let difficolta: LivelloDifficolta
    let configurazione: ConfigurazioneGioco
    
    // 游戏状态
    private(set) var tessere: [ModelloTessera] = []
    private(set) var numeriTarget: [Int] = []
    private(set) var targetsOccupati: [Int: ModelloTessera] = [:]  // 位置 -> 占用的牌
    
    private var tipoCorretto: TipoTessera?  // 正确的花色（第一次选择后确定）
    
    // 统计信息
    private(set) var punteggio: Int = 0
    private(set) var numeroMosse: Int = 0
    private(set) var level: Int = 1
    
    init(difficolta: LivelloDifficolta) {
        self.difficolta = difficolta
        self.configurazione = ConfigurazioneGioco.per(difficolta: difficolta)
        
        // 从本地存储加载Level
        if let savedLevel = GestoreStorage.condiviso.caricaLevel(perDifficolta: difficolta) {
            self.level = savedLevel
        }
        
        inizializzaGioco()
    }
    
    // MARK: - Inizializzazione
    private func inizializzaGioco() {
        generaNumeriTarget()
        generaTessere()
        tipoCorretto = nil
        targetsOccupati.removeAll()
    }
    
    // 生成目标数字（顶部显示的数字麻将，无花色）
    private func generaNumeriTarget() {
        numeriTarget.removeAll()
        
        let intervallo = Array(configurazione.intervalloValori)
        var disponibili = intervallo.shuffled()
        
        // 随机选择指定数量的不重复数字
        for _ in 0..<configurazione.numeroTarget {
            if let numero = disponibili.first {
                numeriTarget.append(numero)
                disponibili.removeFirst()
            }
        }
        
        // 保持随机顺序，不排序
    }
    
    // 生成Grid中的麻将牌（带花色）
    private func generaTessere() {
        tessere.removeAll()
        
        let totaleTessere = configurazione.numeroRighe * configurazione.numeroColonne
        
        // 随机选择一个正确的花色（只使用前三种：Ytsau, Beork, Nkayz）
        let tipiDisponibili: [TipoTessera] = [.ytsau, .beork, .nkayz]
        let tipoVincente = tipiDisponibili.randomElement()!
        
        // 首先确保包含所有目标数字对应的正确花色牌
        for numero in numeriTarget {
            tessere.append(ModelloTessera(
                id: UUID().uuidString,
                numero: numero,
                tipo: tipoVincente,
                selezionata: false,
                usata: false
            ))
        }
        
        // 填充剩余的牌
        while tessere.count < totaleTessere {
            let tipoRandom = tipiDisponibili.randomElement()!
            let numeroRandom = Int.random(in: configurazione.intervalloValori)
            
            tessere.append(ModelloTessera(
                id: UUID().uuidString,
                numero: numeroRandom,
                tipo: tipoRandom,
                selezionata: false,
                usata: false
            ))
        }
        
        // 打乱顺序
        tessere.shuffle()
    }
    
    // MARK: - Selezione Tessera
    func selezionaTessera(_ tessera: ModelloTessera) {
        guard !tessera.usata else { return }
        
        numeroMosse += 1
        
        // 检查1：数字是否在目标列表中
        guard numeriTarget.contains(tessera.numero) else {
            fallisciGioco(motivo: "Wrong number! The number \(tessera.numero) is not in the target numbers.")
            return
        }
        
        // 检查2：该数字位置是否已被占用
        if let posizione = numeriTarget.firstIndex(of: tessera.numero) {
            if targetsOccupati[posizione] != nil {
                fallisciGioco(motivo: "Position already occupied! You already selected a tile for number \(tessera.numero).")
                return
            }
        }
        
        // 检查3：花色是否一致
        if let tipoCorretto = tipoCorretto {
            // 已经选择过牌了，检查花色是否一致
            if tessera.tipo != tipoCorretto {
                fallisciGioco(motivo: "Wrong suit! You must select tiles of the same suit (\(tipoCorretto.nomeLocalizzato)).")
                return
            }
        } else {
            // 第一次选择，设定正确花色
            tipoCorretto = tessera.tipo
        }
        
        // 所有检查通过，标记该牌为已使用
        if let indice = tessere.firstIndex(where: { $0.id == tessera.id }) {
            tessere[indice].contrassegnaOccupato()
        }
        
        // 占用目标位置
        if let posizione = numeriTarget.firstIndex(of: tessera.numero) {
            targetsOccupati[posizione] = tessera
        }
        
        // 计算分数
        calcolaPunteggio(perNumero: tessera.numero)
        
        delegato?.tesseraSelezionataCorretta(tessera: tessera, posizione: numeriTarget.firstIndex(of: tessera.numero) ?? 0)
        delegato?.punteggioAggiornato()
        
        // 检查是否完成
        if verificaCompletamento() {
            completaGioco()
        }
    }
    
    // MARK: - Logica Gioco
    private func verificaCompletamento() -> Bool {
        return targetsOccupati.count == numeriTarget.count
    }
    
    private func completaGioco() {
        // Level升级
        level += 1
        GestoreStorage.condiviso.salvaLevel(level, perDifficolta: difficolta)
        
        delegato?.levelAggiornato()
        delegato?.giocoCompletato()
    }
    
    private func fallisciGioco(motivo: String) {
        // Level清0
        level = 1
        GestoreStorage.condiviso.salvaLevel(1, perDifficolta: difficolta)
        
        delegato?.levelAggiornato()
        delegato?.giocoFallito(motivo: motivo)
    }
    
    private func calcolaPunteggio(perNumero numero: Int) {
        let puntiBase = numero * 10
        let bonusDifficolta = configurazione.numeroTarget * 5
        let bonusLevel = level * 10
        punteggio += puntiBase + bonusDifficolta + bonusLevel
    }
    
    // MARK: - Accessori
    func ottieniTessere() -> [ModelloTessera] {
        return tessere
    }
    
    func ottieniNumeriTarget() -> [Int] {
        return numeriTarget
    }
    
    func ottieniLevel() -> Int {
        return level
    }
    
    func riavvia() {
        punteggio = 0
        numeroMosse = 0
        inizializzaGioco()
    }
}
