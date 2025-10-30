//
//  VistaTessera.swift
//  OneToOne
//
//  Created by AI Assistant
//

import UIKit

// MARK: - Vista Tessera (Tile View)
class VistaTessera: UIView {
    
    var tessera: ModelloTessera? {
        didSet {
            aggiorna()
        }
    }
    
    private let containerView = UIView()
    private let immagineView = UIImageView()
    private let bordoGradiente = CAGradientLayer()
    private let sfondoTessera = UIView()
    private let overlayUsata = UIView()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        configura()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        configura()
    }
    
    private func configura() {
        // Sfondo tessera
        sfondoTessera.backgroundColor = UIColor(red: 0.95, green: 0.92, blue: 0.85, alpha: 1.0)
        sfondoTessera.layer.cornerRadius = 12
        sfondoTessera.layer.shadowColor = UIColor.black.cgColor
        sfondoTessera.layer.shadowOffset = CGSize(width: 0, height: 4)
        sfondoTessera.layer.shadowRadius = 6
        sfondoTessera.layer.shadowOpacity = 0.3
        addSubview(sfondoTessera)
        
        // Bordo gradiente
        bordoGradiente.cornerRadius = 12
        bordoGradiente.masksToBounds = true
        layer.insertSublayer(bordoGradiente, at: 0)
        
        // Container per immagine
        containerView.backgroundColor = .clear
        addSubview(containerView)
        
        // Immagine麻将牌
        immagineView.contentMode = .scaleAspectFit
        immagineView.clipsToBounds = true
        containerView.addSubview(immagineView)
        
        // Overlay per tessere usate
        overlayUsata.backgroundColor = UIColor(white: 0, alpha: 0.5)
        overlayUsata.layer.cornerRadius = 12
        overlayUsata.isHidden = true
        addSubview(overlayUsata)
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        
        sfondoTessera.frame = bounds.insetBy(dx: 3, dy: 3)
        bordoGradiente.frame = bounds
        containerView.frame = bounds
        immagineView.frame = bounds.insetBy(dx: 8, dy: 8)
        overlayUsata.frame = bounds.insetBy(dx: 3, dy: 3)
    }
    
    func aggiorna() {
        guard let tessera = tessera else { return }
        
        // 设置麻将牌图片
        let nomeImmagine = tessera.nomeImmagine
        immagineView.image = UIImage(named: nomeImmagine)
        
        if tessera.usata {
            // 已使用的牌 - 半透明和覆盖层
            sfondoTessera.alpha = 0.5
            immagineView.alpha = 0.5
            overlayUsata.isHidden = false
            bordoGradiente.colors = [
                UIColor(white: 0.7, alpha: 0.5).cgColor,
                UIColor(white: 0.6, alpha: 0.5).cgColor
            ]
            isUserInteractionEnabled = false
        } else if tessera.selezionata {
            // 选中的牌 - 高亮显示
            sfondoTessera.alpha = 1.0
            immagineView.alpha = 1.0
            overlayUsata.isHidden = true
            bordoGradiente.colors = [
                UIColor(red: 1.0, green: 0.85, blue: 0.3, alpha: 1.0).cgColor,
                UIColor(red: 1.0, green: 0.7, blue: 0.2, alpha: 1.0).cgColor
            ]
            
            // Animazione pulse
            UIView.animate(withDuration: 0.3, delay: 0, options: [.autoreverse, .repeat], animations: {
                self.transform = CGAffineTransform(scaleX: 1.05, y: 1.05)
            })
        } else {
            // 正常的牌
            sfondoTessera.alpha = 1.0
            immagineView.alpha = 1.0
            overlayUsata.isHidden = true
            
            // 根据花色设置边框颜色
            let coloreBase = tessera.tipo.coloreBase
            bordoGradiente.colors = [
                coloreBase.withAlphaComponent(0.8).cgColor,
                coloreBase.withAlphaComponent(0.6).cgColor
            ]
            
            // 移除动画
            layer.removeAllAnimations()
            transform = .identity
            isUserInteractionEnabled = true
        }
        
        bordoGradiente.startPoint = CGPoint(x: 0, y: 0)
        bordoGradiente.endPoint = CGPoint(x: 1, y: 1)
    }
    
    func animazioneSuccesso(completamento: @escaping () -> Void) {
        UIView.animate(withDuration: 0.2, animations: {
            self.transform = CGAffineTransform(scaleX: 1.2, y: 1.2)
        }) { _ in
            UIView.animate(withDuration: 0.3, animations: {
                self.transform = .identity
                self.overlayUsata.isHidden = false
            }) { _ in
                completamento()
            }
        }
    }
    
    func animazioneErrore() {
        let animazione = CAKeyframeAnimation(keyPath: "transform.translation.x")
        animazione.timingFunction = CAMediaTimingFunction(name: .linear)
        animazione.duration = 0.5
        animazione.values = [-10.0, 10.0, -8.0, 8.0, -5.0, 5.0, 0.0]
        layer.add(animazione, forKey: "shake")
    }
}
