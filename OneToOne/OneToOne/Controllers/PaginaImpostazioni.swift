//
//  PaginaImpostazioni.swift
//  OneToOne
//
//  Created by AI Assistant
//

import UIKit

// MARK: - Pagina Impostazioni (Settings Page)
class PaginaImpostazioni: UIViewController {
    
    private let livelloSfondo = CAGradientLayer()
    private let barraSuperiore = UIView()
    private let pulsanteIndietro = UIButton(type: .system)
    private let titoloLabel = UILabel()
    
    private let scrollView = UIScrollView()
    private let containerContenuto = UIView()
    
    // Sezioni impostazioni
    private let sezioneInformazioni = SezioneImpostazioni(titolo: "ℹ️ Information")
    private let pulsanteInformazioni = PulsanteImpostazioni(titolo: "About OneToOne", stile: .informativo)
    private let pulsanteAiuto = PulsanteImpostazioni(titolo: "How to Play", stile: .informativo)
    
    private let sezioneAvanzate = SezioneImpostazioni(titolo: "⚙️ Advanced")
    private let pulsanteRipristina = PulsanteImpostazioni(titolo: "Reset All Data", stile: .distruttivo)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configuraInterfaccia()
        configuraSfondo()
        configuraBarraSuperiore()
        configuraScrollView()
        configuraImpostazioni()
        caricaImpostazioni()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        livelloSfondo.frame = view.bounds
        layoutComponenti()
    }
    
    private func configuraInterfaccia() {
        view.backgroundColor = UIColor(red: 0.95, green: 0.92, blue: 0.85, alpha: 1.0)
    }
    
    private func configuraSfondo() {
        livelloSfondo.colors = [
            UIColor(red: 0.3, green: 0.25, blue: 0.35, alpha: 1.0).cgColor,
            UIColor(red: 0.15, green: 0.1, blue: 0.2, alpha: 1.0).cgColor
        ]
        livelloSfondo.startPoint = CGPoint(x: 0.5, y: 0)
        livelloSfondo.endPoint = CGPoint(x: 0.5, y: 1)
        view.layer.insertSublayer(livelloSfondo, at: 0)
    }
    
    private func configuraBarraSuperiore() {
        barraSuperiore.backgroundColor = UIColor(white: 0, alpha: 0.3)
        view.addSubview(barraSuperiore)
        
        pulsanteIndietro.setTitle("← Back", for: .normal)
        pulsanteIndietro.setTitleColor(.white, for: .normal)
        pulsanteIndietro.titleLabel?.font = UIFont.boldSystemFont(ofSize: 18)
        pulsanteIndietro.addTarget(self, action: #selector(tornaIndietro), for: .touchUpInside)
        barraSuperiore.addSubview(pulsanteIndietro)
        
        titoloLabel.text = "⚙️ Settings"
        titoloLabel.font = UIFont.boldSystemFont(ofSize: 28)
        titoloLabel.textColor = UIColor(red: 1.0, green: 0.95, blue: 0.7, alpha: 1.0)
        titoloLabel.textAlignment = .center
        barraSuperiore.addSubview(titoloLabel)
    }
    
    private func configuraScrollView() {
        scrollView.showsVerticalScrollIndicator = true
        scrollView.alwaysBounceVertical = true
        view.addSubview(scrollView)
        
        scrollView.addSubview(containerContenuto)
    }
    
    private func configuraImpostazioni() {
        // Sezione Informazioni
        containerContenuto.addSubview(sezioneInformazioni)
        
        pulsanteInformazioni.addTarget(self, action: #selector(mostraInformazioni), for: .touchUpInside)
        containerContenuto.addSubview(pulsanteInformazioni)
        
        pulsanteAiuto.addTarget(self, action: #selector(mostraAiuto), for: .touchUpInside)
        containerContenuto.addSubview(pulsanteAiuto)
        
        // Sezione Avanzate
        containerContenuto.addSubview(sezioneAvanzate)
        
        pulsanteRipristina.addTarget(self, action: #selector(ripristinaDati), for: .touchUpInside)
        containerContenuto.addSubview(pulsanteRipristina)
    }
    
    private func layoutComponenti() {
        let safeArea = view.safeAreaInsets
        let larghezza = view.bounds.width
        let altezza = view.bounds.height
        
        // Barra superiore
        let altezzaBarra: CGFloat = 100
        barraSuperiore.frame = CGRect(x: 0, y: 0, width: larghezza, height: safeArea.top + altezzaBarra)
        
        pulsanteIndietro.frame = CGRect(x: 15, y: safeArea.top + 10, width: 100, height: 40)
        titoloLabel.frame = CGRect(x: 0, y: safeArea.top + 50, width: larghezza, height: 40)
        
        // Scroll view
        let topScroll = barraSuperiore.frame.maxY
        scrollView.frame = CGRect(
            x: 0,
            y: topScroll,
            width: larghezza,
            height: altezza - topScroll - safeArea.bottom
        )
        
        // Layout contenuto
        let padding: CGFloat = 20
        var yCorrente: CGFloat = padding
        
        // Sezione Informazioni
        sezioneInformazioni.frame = CGRect(x: padding, y: yCorrente, width: larghezza - padding * 2, height: 40)
        yCorrente += 50
        
        pulsanteInformazioni.frame = CGRect(x: padding, y: yCorrente, width: larghezza - padding * 2, height: 50)
        yCorrente += 60
        
        pulsanteAiuto.frame = CGRect(x: padding, y: yCorrente, width: larghezza - padding * 2, height: 50)
        yCorrente += 70
        
        // Sezione Avanzate
        sezioneAvanzate.frame = CGRect(x: padding, y: yCorrente, width: larghezza - padding * 2, height: 40)
        yCorrente += 50
        
        pulsanteRipristina.frame = CGRect(x: padding, y: yCorrente, width: larghezza - padding * 2, height: 50)
        yCorrente += 70
        
        containerContenuto.frame = CGRect(x: 0, y: 0, width: larghezza, height: yCorrente)
        scrollView.contentSize = CGSize(width: larghezza, height: yCorrente)
    }
    
    private func caricaImpostazioni() {
        // 不再需要加载设置
    }
    
    @objc private func mostraInformazioni() {
        let messaggio = """
        Mahjong OneToOne - Math Puzzle Game
        Version 1.0
        
        A challenging puzzle game where you match number tiles to reach target sums. Test your mental math skills across three difficulty levels!
        
        Developed with ❤️
        © 2025
        """
        
        let alert = DialogoPersonalizzato(
            titolo: "About OneToOne",
            messaggio: messaggio,
            pulsanti: [("OK", .primario)]
        )
        
        alert.mostra(in: self) { _ in }
    }
    
    @objc private func mostraAiuto() {
        let messaggio = """
        How to Play:
        
        🎯 Match two number tiles that add up to a target number
        
        ⭐️ Each successful match earns points
        
        🏆 Clear all tiles to win the game
        
        💡 Strategy Tips:
        • Plan ahead - look for multiple possible matches
        • Higher difficulty = more points
        • Complete games faster for better scores
        """
        
        let alert = DialogoPersonalizzato(
            titolo: "How to Play",
            messaggio: messaggio,
            pulsanti: [("Got it!", .primario)]
        )
        
        alert.mostra(in: self) { _ in }
    }
    
    @objc private func ripristinaDati() {
        let alert = DialogoPersonalizzato(
            titolo: "Reset All Data",
            messaggio: "This will delete all your game records and reset settings to default. This action cannot be undone!",
            pulsanti: [
                ("Cancel", .secondario),
                ("Reset", .distruttivo)
            ]
        )
        
        alert.mostra(in: self) { [weak self] indice in
            if indice == 1 {
                GestoreStorage.condiviso.ripristinaTutto()
                self?.caricaImpostazioni()
                
                let conferma = DialogoPersonalizzato(
                    titolo: "Reset Complete",
                    messaggio: "All data has been reset successfully.",
                    pulsanti: [("OK", .primario)]
                )
                conferma.mostra(in: self!) { _ in }
            }
        }
    }
    
    @objc private func tornaIndietro() {
        dismiss(animated: true)
    }
    
    override var supportedInterfaceOrientations: UIInterfaceOrientationMask {
        return .portrait
    }
}

// MARK: - Sezione Impostazioni
class SezioneImpostazioni: UIView {
    
    private let label = UILabel()
    
    init(titolo: String) {
        super.init(frame: .zero)
        
        label.text = titolo
        label.font = UIFont.boldSystemFont(ofSize: 18)
        label.textColor = UIColor(red: 1.0, green: 0.95, blue: 0.7, alpha: 1.0)
        addSubview(label)
        
        backgroundColor = UIColor(white: 1, alpha: 0.1)
        layer.cornerRadius = 8
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        label.frame = bounds.insetBy(dx: 15, dy: 5)
    }
}

// MARK: - Pulsante Impostazioni
class PulsanteImpostazioni: UIButton {
    
    enum Stile {
        case informativo
        case distruttivo
    }
    
    private let stile: Stile
    
    init(titolo: String, stile: Stile) {
        self.stile = stile
        super.init(frame: .zero)
        
        setTitle(titolo, for: .normal)
        titleLabel?.font = UIFont.boldSystemFont(ofSize: 16)
        
        switch stile {
        case .informativo:
            setTitleColor(.white, for: .normal)
            backgroundColor = UIColor(white: 1, alpha: 0.2)
            layer.borderColor = UIColor(white: 1, alpha: 0.4).cgColor
        case .distruttivo:
            setTitleColor(.white, for: .normal)
            backgroundColor = UIColor(red: 0.8, green: 0.2, blue: 0.2, alpha: 0.6)
            layer.borderColor = UIColor(red: 1.0, green: 0.3, blue: 0.3, alpha: 0.8).cgColor
        }
        
        layer.cornerRadius = 12
        layer.borderWidth = 2
        
        // Effetto touch
        addTarget(self, action: #selector(touchGiu), for: .touchDown)
        addTarget(self, action: #selector(touchSu), for: [.touchUpInside, .touchUpOutside, .touchCancel])
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    @objc private func touchGiu() {
        UIView.animate(withDuration: 0.1) {
            self.transform = CGAffineTransform(scaleX: 0.95, y: 0.95)
            self.alpha = 0.7
        }
    }
    
    @objc private func touchSu() {
        UIView.animate(withDuration: 0.1) {
            self.transform = .identity
            self.alpha = 1.0
        }
    }
}

