//
//  DialogoPersonalizzato.swift
//  OneToOne
//
//  Created by AI Assistant
//

import UIKit

// MARK: - Dialogo Personalizzato (Custom Dialog)
class DialogoPersonalizzato: UIView {
    
    enum StilePulsante {
        case primario
        case secondario
        case distruttivo
    }
    
    private let containerView = UIView()
    private let titoloLabel = UILabel()
    private let messaggioLabel = UILabel()
    private let stackPulsanti = UIStackView()
    
    private var completamento: ((Int) -> Void)?
    
    init(titolo: String, messaggio: String, pulsanti: [(String, StilePulsante)]) {
        super.init(frame: .zero)
        configura(titolo: titolo, messaggio: messaggio, pulsanti: pulsanti)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func configura(titolo: String, messaggio: String, pulsanti: [(String, StilePulsante)]) {
        backgroundColor = UIColor(white: 0, alpha: 0.6)
        
        // Container
        containerView.backgroundColor = UIColor(red: 0.95, green: 0.92, blue: 0.85, alpha: 1.0)
        containerView.layer.cornerRadius = 20
        containerView.layer.shadowColor = UIColor.black.cgColor
        containerView.layer.shadowOffset = CGSize(width: 0, height: 10)
        containerView.layer.shadowRadius = 20
        containerView.layer.shadowOpacity = 0.5
        addSubview(containerView)
        
        // Titolo
        titoloLabel.text = titolo
        titoloLabel.font = UIFont.boldSystemFont(ofSize: 24)
        titoloLabel.textColor = UIColor(red: 0.2, green: 0.35, blue: 0.3, alpha: 1.0)
        titoloLabel.textAlignment = .center
        titoloLabel.numberOfLines = 0
        containerView.addSubview(titoloLabel)
        
        // Messaggio
        messaggioLabel.text = messaggio
        messaggioLabel.font = UIFont.systemFont(ofSize: 16)
        messaggioLabel.textColor = UIColor(red: 0.3, green: 0.3, blue: 0.3, alpha: 1.0)
        messaggioLabel.textAlignment = .center
        messaggioLabel.numberOfLines = 0
        containerView.addSubview(messaggioLabel)
        
        // Stack pulsanti
        stackPulsanti.axis = .horizontal
        stackPulsanti.distribution = .fillEqually
        stackPulsanti.spacing = 15
        containerView.addSubview(stackPulsanti)
        
        // Crea pulsanti
        for (indice, (testo, stile)) in pulsanti.enumerated() {
            let pulsante = creaPulsante(testo: testo, stile: stile, tag: indice)
            stackPulsanti.addArrangedSubview(pulsante)
        }
    }
    
    private func creaPulsante(testo: String, stile: StilePulsante, tag: Int) -> UIButton {
        let pulsante = UIButton(type: .system)
        pulsante.setTitle(testo, for: .normal)
        pulsante.titleLabel?.font = UIFont.boldSystemFont(ofSize: 18)
        pulsante.layer.cornerRadius = 12
        pulsante.tag = tag
        pulsante.addTarget(self, action: #selector(pulsantePremuto(_:)), for: .touchUpInside)
        
        switch stile {
        case .primario:
            pulsante.backgroundColor = UIColor(red: 0.3, green: 0.5, blue: 0.45, alpha: 1.0)
            pulsante.setTitleColor(.white, for: .normal)
        case .secondario:
            pulsante.backgroundColor = UIColor(white: 0.8, alpha: 1.0)
            pulsante.setTitleColor(UIColor(red: 0.3, green: 0.3, blue: 0.3, alpha: 1.0), for: .normal)
        case .distruttivo:
            pulsante.backgroundColor = UIColor(red: 0.8, green: 0.3, blue: 0.3, alpha: 1.0)
            pulsante.setTitleColor(.white, for: .normal)
        }
        
        return pulsante
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        
        let larghezza: CGFloat = min(bounds.width - 60, 350)
        let padding: CGFloat = 25
        
        // Calcola altezza necessaria
        let larghezzaMessaggio = larghezza - (padding * 2)
        let altezzaTitolo = titoloLabel.sizeThatFits(CGSize(width: larghezzaMessaggio, height: .greatestFiniteMagnitude)).height
        let altezzaMessaggio = messaggioLabel.sizeThatFits(CGSize(width: larghezzaMessaggio, height: .greatestFiniteMagnitude)).height
        let altezzaPulsanti: CGFloat = 50
        let altezzaTotale = padding + altezzaTitolo + 15 + altezzaMessaggio + 25 + altezzaPulsanti + padding
        
        containerView.frame = CGRect(
            x: (bounds.width - larghezza) / 2,
            y: (bounds.height - altezzaTotale) / 2,
            width: larghezza,
            height: altezzaTotale
        )
        
        var yCorrente: CGFloat = padding
        
        titoloLabel.frame = CGRect(x: padding, y: yCorrente, width: larghezzaMessaggio, height: altezzaTitolo)
        yCorrente += altezzaTitolo + 15
        
        messaggioLabel.frame = CGRect(x: padding, y: yCorrente, width: larghezzaMessaggio, height: altezzaMessaggio)
        yCorrente += altezzaMessaggio + 25
        
        stackPulsanti.frame = CGRect(x: padding, y: yCorrente, width: larghezzaMessaggio, height: altezzaPulsanti)
    }
    
    @objc private func pulsantePremuto(_ sender: UIButton) {
        nascondi {
            self.completamento?(sender.tag)
        }
    }
    
    func mostra(in viewController: UIViewController, completamento: @escaping (Int) -> Void) {
        self.completamento = completamento
        
        guard let finestra = viewController.view.window else { return }
        
        self.frame = finestra.bounds
        finestra.addSubview(self)
        
        // Animazione entrata
        self.alpha = 0
        containerView.transform = CGAffineTransform(scaleX: 0.8, y: 0.8)
        
        UIView.animate(withDuration: 0.3, delay: 0, usingSpringWithDamping: 0.8, initialSpringVelocity: 0, options: [], animations: {
            self.alpha = 1
            self.containerView.transform = .identity
        })
    }
    
    private func nascondi(completamento: @escaping () -> Void) {
        UIView.animate(withDuration: 0.2, animations: {
            self.alpha = 0
            self.containerView.transform = CGAffineTransform(scaleX: 0.9, y: 0.9)
        }) { _ in
            self.removeFromSuperview()
            completamento()
        }
    }
}

