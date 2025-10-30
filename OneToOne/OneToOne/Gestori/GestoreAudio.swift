//
//  GestoreAudio.swift
//  OneToOne
//
//  Created by AI Assistant
//

import AVFoundation
import UIKit

// MARK: - Tipo Suono (Sound Type)
enum TipoSuono {
    case abbinamentoCorretto
    case abbinamentoErrato
    case selezione
    case vittoria
    case sconfitta
}

// MARK: - Gestore Audio (Audio Manager)
class GestoreAudio {
    static let condiviso = GestoreAudio()
    
    private var riproduttoreMusica: AVAudioPlayer?
    private var riproduttoreSuoni: [TipoSuono: AVAudioPlayer] = [:]
    
    private init() {
        configuraSuoni()
    }
    
    private func configuraSuoni() {
        // Nota: Poiché non abbiamo file audio reali, useremo i suoni di sistema
        // In un'app reale, qui carichereste i vostri file audio
    }
    
    // MARK: - Musica di Sfondo
    func riproduciMusicaDiSfondo() {
        let impostazioni = GestoreStorage.condiviso.ottieniImpostazioni()
        guard impostazioni.musicaAbilitata else { return }
        
        // In un'app reale, qui riprodurreste la musica di sfondo
        // riproduttoreMusica?.play()
    }
    
    func fermaMusica() {
        riproduttoreMusica?.stop()
    }
    
    func mettiInPausaMusica() {
        riproduttoreMusica?.pause()
    }
    
    func riprendiMusica() {
        riproduttoreMusica?.play()
    }
    
    // MARK: - Effetti Sonori
    func riproduciSuono(_ tipo: TipoSuono) {
        let impostazioni = GestoreStorage.condiviso.ottieniImpostazioni()
        guard impostazioni.suoniAbilitati else { return }
        
        // Usa suoni di sistema per feedback tattile
        switch tipo {
        case .abbinamentoCorretto:
            UINotificationFeedbackGenerator().notificationOccurred(.success)
        case .abbinamentoErrato:
            UINotificationFeedbackGenerator().notificationOccurred(.error)
        case .selezione:
            UIImpactFeedbackGenerator(style: .light).impactOccurred()
        case .vittoria:
            UINotificationFeedbackGenerator().notificationOccurred(.success)
            // Vibrazione multipla per vittoria
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
                UINotificationFeedbackGenerator().notificationOccurred(.success)
            }
        case .sconfitta:
            UINotificationFeedbackGenerator().notificationOccurred(.warning)
        }
    }
    
    // MARK: - Volume
    func impostaVolume(_ volume: Float) {
        riproduttoreMusica?.volume = volume
    }
}

