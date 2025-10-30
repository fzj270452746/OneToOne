//
//  PulsanteMenu.swift
//  OneToOne
//
//  Created by AI Assistant
//

import UIKit

// MARK: - Pulsante Menu (Menu Button)
class PulsanteMenu: UIButton {
    
    private let gradienteLayer = CAGradientLayer()
    private let iconaLabel = UILabel()
    private let titoloLabel = UILabel()
    private let descrizioneLabel = UILabel()
    
    init(icona: String, titolo: String, descrizione: String, coloriGradiente: [UIColor]) {
        super.init(frame: .zero)
        configura(icona: icona, titolo: titolo, descrizione: descrizione, coloriGradiente: coloriGradiente)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func configura(icona: String, titolo: String, descrizione: String, coloriGradiente: [UIColor]) {
        // Gradiente
        gradienteLayer.colors = coloriGradiente.map { $0.cgColor }
        gradienteLayer.startPoint = CGPoint(x: 0, y: 0)
        gradienteLayer.endPoint = CGPoint(x: 1, y: 1)
        gradienteLayer.cornerRadius = 20
        layer.insertSublayer(gradienteLayer, at: 0)
        
        // Stile
        layer.cornerRadius = 20
        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOffset = CGSize(width: 0, height: 6)
        layer.shadowRadius = 12
        layer.shadowOpacity = 0.3
        
        // Bordo
        layer.borderWidth = 3
        layer.borderColor = UIColor(white: 1, alpha: 0.3).cgColor
        
        // Icona
        iconaLabel.text = icona
        iconaLabel.font = UIFont.systemFont(ofSize: 40)
        iconaLabel.textAlignment = .center
        addSubview(iconaLabel)
        
        // Titolo
        titoloLabel.text = titolo
        titoloLabel.font = UIFont.boldSystemFont(ofSize: 22)
        titoloLabel.textColor = .white
        titoloLabel.textAlignment = .left
        titoloLabel.shadowColor = UIColor.black.withAlphaComponent(0.3)
        titoloLabel.shadowOffset = CGSize(width: 0, height: 2)
        addSubview(titoloLabel)
        
        // Descrizione
        descrizioneLabel.text = descrizione
        descrizioneLabel.font = UIFont.systemFont(ofSize: 14)
        descrizioneLabel.textColor = UIColor(white: 1, alpha: 0.9)
        descrizioneLabel.textAlignment = .left
        descrizioneLabel.numberOfLines = 2
        addSubview(descrizioneLabel)
        
        // Interazione
        addTarget(self, action: #selector(touchGiu), for: .touchDown)
        addTarget(self, action: #selector(touchSu), for: [.touchUpInside, .touchUpOutside, .touchCancel])
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        
        gradienteLayer.frame = bounds
        
        let larghezza = bounds.width
        let altezza = bounds.height
        let padding: CGFloat = 20
        
        iconaLabel.frame = CGRect(x: padding, y: (altezza - 50) / 2, width: 50, height: 50)
        
        let xTesto = padding + 60
        let larghezzaTesto = larghezza - xTesto - padding
        
        // 计算文本总高度并垂直居中
        let altezzaTitolo: CGFloat = 28
        let altezzaDescrizione: CGFloat = 40
        let spazioTraTesti: CGFloat = 2
        let altezzaTotaleContenuto = altezzaTitolo + spazioTraTesti + altezzaDescrizione
        let yInizio = (altezza - altezzaTotaleContenuto) / 2
        
        titoloLabel.frame = CGRect(x: xTesto, y: yInizio, width: larghezzaTesto, height: altezzaTitolo)
        descrizioneLabel.frame = CGRect(x: xTesto, y: titoloLabel.frame.maxY + spazioTraTesti, width: larghezzaTesto, height: altezzaDescrizione)
    }
    
    @objc private func touchGiu() {
        UIView.animate(withDuration: 0.1) {
            self.transform = CGAffineTransform(scaleX: 0.96, y: 0.96)
            self.alpha = 0.8
        }
    }
    
    @objc private func touchSu() {
        UIView.animate(withDuration: 0.1, delay: 0, usingSpringWithDamping: 0.5, initialSpringVelocity: 3, options: [], animations: {
            self.transform = .identity
            self.alpha = 1.0
        })
    }
    
    func impostaEvidenziato(_ evidenziato: Bool) {
        if evidenziato {
            layer.borderColor = UIColor(red: 1.0, green: 0.85, blue: 0.3, alpha: 0.8).cgColor
            layer.borderWidth = 4
        } else {
            layer.borderColor = UIColor(white: 1, alpha: 0.3).cgColor
            layer.borderWidth = 3
        }
    }
}

