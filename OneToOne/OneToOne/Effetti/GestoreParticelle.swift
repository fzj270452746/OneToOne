//
//  GestoreParticelle.swift
//  OneToOne
//
//  Created by AI Assistant
//

import UIKit

// MARK: - Gestore Particelle (Particle Manager)
class GestoreParticelle {
    
    static let condiviso = GestoreParticelle()
    
    private init() {}
    
    func emettiParticelleVittoria(daVista vista: UIView, alCentro centro: CGPoint) {
        let emettitore = CAEmitterLayer()
        emettitore.emitterPosition = centro
        emettitore.emitterShape = .circle
        emettitore.emitterSize = CGSize(width: 10, height: 10)
        emettitore.renderMode = .additive
        
        let cella = creaPartcellaVittoria()
        emettitore.emitterCells = [cella]
        
        vista.layer.addSublayer(emettitore)
        
        // Rimuovi dopo l'animazione
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
            emettitore.removeFromSuperlayer()
        }
    }
    
    private func creaPartcellaVittoria() -> CAEmitterCell {
        let cella = CAEmitterCell()
        
        // Crea un'immagine di particella
        cella.contents = creaImmagineParticella(colore: .systemYellow).cgImage
        
        cella.birthRate = 50
        cella.lifetime = 2.0
        cella.lifetimeRange = 0.5
        cella.velocity = 100
        cella.velocityRange = 50
        cella.emissionRange = .pi * 2
        cella.spin = 2
        cella.spinRange = 4
        cella.scale = 0.5
        cella.scaleRange = 0.3
        cella.alphaSpeed = -0.5
        
        return cella
    }
    
    func emettiParticelleSuccesso(daVista vista: UIView, alCentro centro: CGPoint) {
        let emettitore = CAEmitterLayer()
        emettitore.emitterPosition = centro
        emettitore.emitterShape = .circle
        emettitore.emitterSize = CGSize(width: 5, height: 5)
        
        let cella = creaParticellaSuccesso()
        emettitore.emitterCells = [cella]
        
        vista.layer.addSublayer(emettitore)
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            emettitore.removeFromSuperlayer()
        }
    }
    
    private func creaParticellaSuccesso() -> CAEmitterCell {
        let cella = CAEmitterCell()
        cella.contents = creaImmagineParticella(colore: .systemGreen).cgImage
        
        cella.birthRate = 30
        cella.lifetime = 1.0
        cella.lifetimeRange = 0.3
        cella.velocity = 80
        cella.velocityRange = 30
        cella.emissionRange = .pi * 2
        cella.scale = 0.3
        cella.scaleRange = 0.2
        cella.alphaSpeed = -1.0
        
        return cella
    }
    
    func emettiParticelleSconfitta(daVista vista: UIView, alCentro centro: CGPoint) {
        let emettitore = CAEmitterLayer()
        emettitore.emitterPosition = centro
        emettitore.emitterShape = .circle
        emettitore.emitterSize = CGSize(width: 5, height: 5)
        
        let cella = creaParticellaSconfitta()
        emettitore.emitterCells = [cella]
        
        vista.layer.addSublayer(emettitore)
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            emettitore.removeFromSuperlayer()
        }
    }
    
    private func creaParticellaSconfitta() -> CAEmitterCell {
        let cella = CAEmitterCell()
        cella.contents = creaImmagineParticella(colore: .systemRed).cgImage
        
        cella.birthRate = 40
        cella.lifetime = 0.8
        cella.lifetimeRange = 0.2
        cella.velocity = 60
        cella.velocityRange = 20
        cella.emissionRange = .pi * 2
        cella.scale = 0.3
        cella.scaleRange = 0.15
        cella.alphaSpeed = -1.2
        
        return cella
    }
    
    private func creaImmagineParticella(colore: UIColor, dimensione: CGSize = CGSize(width: 10, height: 10)) -> UIImage {
        let renderer = UIGraphicsImageRenderer(size: dimensione)
        return renderer.image { context in
            colore.setFill()
            context.cgContext.fillEllipse(in: CGRect(origin: .zero, size: dimensione))
        }
    }
    
    func emettiCoriandoliVittoria(inVista vista: UIView) {
        let emettitore = CAEmitterLayer()
        emettitore.emitterPosition = CGPoint(x: vista.bounds.width / 2, y: -50)
        emettitore.emitterShape = .line
        emettitore.emitterSize = CGSize(width: vista.bounds.width, height: 1)
        
        let colori: [UIColor] = [.systemRed, .systemBlue, .systemGreen, .systemYellow, .systemPurple, .systemOrange]
        var celle: [CAEmitterCell] = []
        
        for colore in colori {
            let cella = CAEmitterCell()
            cella.contents = creaCoriandolo(colore: colore).cgImage
            cella.birthRate = 3
            cella.lifetime = 14.0
            cella.velocity = 100
            cella.velocityRange = 50
            cella.emissionRange = .pi / 4
            cella.spin = 3
            cella.spinRange = 6
            cella.yAcceleration = 150
            cella.scale = 0.5
            cella.scaleRange = 0.3
            celle.append(cella)
        }
        
        emettitore.emitterCells = celle
        vista.layer.addSublayer(emettitore)
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) {
            emettitore.birthRate = 0
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 17.0) {
            emettitore.removeFromSuperlayer()
        }
    }
    
    private func creaCoriandolo(colore: UIColor) -> UIImage {
        let dimensione = CGSize(width: 20, height: 12)
        let renderer = UIGraphicsImageRenderer(size: dimensione)
        return renderer.image { context in
            colore.setFill()
            let rettangolo = CGRect(origin: .zero, size: dimensione)
            context.cgContext.fillEllipse(in: rettangolo)
        }
    }
}

