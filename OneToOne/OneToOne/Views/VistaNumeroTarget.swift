//
//  VistaNumeroTarget.swift
//  OneToOne
//
//  Created by AI Assistant
//

import UIKit

// MARK: - Vista Numero Target (Target Number View)
class VistaNumeroTarget: UIView {
    
    var numero: Int = 0 {
        didSet {
            numeroLabel.text = "\(numero)"
        }
    }
    
    private var occupato: Bool = false
    private var tesseraOccupante: ModelloTessera?
    
    private let containerView = UIView()
    private let numeroLabel = UILabel()
    private let immagineView = UIImageView()
    private let bordoView = UIView()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        configura()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        configura()
    }
    
    private func configura() {
        // Bordo
        bordoView.backgroundColor = .clear
        bordoView.layer.cornerRadius = 10
        bordoView.layer.borderWidth = 3
        bordoView.layer.borderColor = UIColor(white: 1, alpha: 0.4).cgColor
        addSubview(bordoView)
        
        // Container
        containerView.backgroundColor = UIColor(white: 0, alpha: 0.3)
        containerView.layer.cornerRadius = 10
        addSubview(containerView)
        
        // Numero（数字麻将，无花色）
        numeroLabel.font = UIFont.boldSystemFont(ofSize: 32)
        numeroLabel.textColor = UIColor(red: 1.0, green: 0.95, blue: 0.7, alpha: 1.0)
        numeroLabel.textAlignment = .center
        numeroLabel.adjustsFontSizeToFitWidth = true
        numeroLabel.minimumScaleFactor = 0.5
        containerView.addSubview(numeroLabel)
        
        // 麻将牌图片（被占用后显示）
        immagineView.contentMode = .scaleAspectFit
        immagineView.clipsToBounds = true
        immagineView.alpha = 0
        containerView.addSubview(immagineView)
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        
        bordoView.frame = bounds
        containerView.frame = bounds.insetBy(dx: 2, dy: 2)
        numeroLabel.frame = containerView.bounds
        immagineView.frame = containerView.bounds.insetBy(dx: 8, dy: 8)
    }
    
    func impostaOccupato(_ tessera: ModelloTessera) {
        occupato = true
        tesseraOccupante = tessera
        
        // 设置麻将牌图片
        immagineView.image = UIImage(named: tessera.nomeImmagine)
        
        // Animazione di sostituzione
        UIView.animate(withDuration: 0.3, animations: {
            self.numeroLabel.alpha = 0
            self.immagineView.alpha = 1
            self.containerView.backgroundColor = UIColor(red: 0.3, green: 0.8, blue: 0.3, alpha: 0.3)
            self.bordoView.layer.borderColor = UIColor(red: 0.3, green: 0.8, blue: 0.3, alpha: 0.8).cgColor
            self.transform = CGAffineTransform(scaleX: 1.1, y: 1.1)
        }) { _ in
            UIView.animate(withDuration: 0.2) {
                self.transform = .identity
            }
        }
    }
    
    func ripristina() {
        occupato = false
        tesseraOccupante = nil
        
        UIView.animate(withDuration: 0.3) {
            self.numeroLabel.alpha = 1
            self.immagineView.alpha = 0
            self.containerView.backgroundColor = UIColor(white: 0, alpha: 0.3)
            self.bordoView.layer.borderColor = UIColor(white: 1, alpha: 0.4).cgColor
        }
    }
    
    func isOccupato() -> Bool {
        return occupato
    }
}
