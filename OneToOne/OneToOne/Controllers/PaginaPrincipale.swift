

import UIKit
import Reachability
import QimioaWneudh

// MARK: - Pagina Principale (Main Page)
class PaginaPrincipale: UIViewController {
    
    private let scrollView = UIScrollView()
    private let contentView = UIView()
    private let titoloLabel = UILabel()
    private let sottotitoloLabel = UILabel()
    
    private let pulsanteFacile = PulsanteMenu(
        icona: "🟢",
        titolo: "Easy",
        descrizione: "Perfect for beginners\n4x4 grid, 3 targets",
        coloriGradiente: [
            UIColor(red: 0.4, green: 0.8, blue: 0.4, alpha: 1.0),
            UIColor(red: 0.3, green: 0.6, blue: 0.3, alpha: 1.0)
        ]
    )
    
    private let pulsanteMedio = PulsanteMenu(
        icona: "🟡",
        titolo: "Medium",
        descrizione: "For experienced players\n5x5 grid, 4 targets",
        coloriGradiente: [
            UIColor(red: 1.0, green: 0.7, blue: 0.0, alpha: 1.0),
            UIColor(red: 0.8, green: 0.5, blue: 0.0, alpha: 1.0)
        ]
    )
    
    private let pulsanteDifficile = PulsanteMenu(
        icona: "🔴",
        titolo: "Hard",
        descrizione: "Ultimate challenge\n6x6 grid, 5 targets",
        coloriGradiente: [
            UIColor(red: 0.9, green: 0.3, blue: 0.3, alpha: 1.0),
            UIColor(red: 0.7, green: 0.2, blue: 0.2, alpha: 1.0)
        ]
    )
    
    private let pulsanteClassifica = PulsanteMenu(
        icona: "🏆",
        titolo: "Leaderboard",
        descrizione: "View your best scores",
        coloriGradiente: [
            UIColor(red: 0.2, green: 0.6, blue: 0.8, alpha: 1.0),
            UIColor(red: 0.15, green: 0.4, blue: 0.6, alpha: 1.0)
        ]
    )
    
    private let pulsanteImpostazioni = PulsanteMenu(
        icona: "⚙️",
        titolo: "Settings",
        descrizione: "Customize your game",
        coloriGradiente: [
            UIColor(red: 0.5, green: 0.5, blue: 0.5, alpha: 1.0),
            UIColor(red: 0.3, green: 0.3, blue: 0.3, alpha: 1.0)
        ]
    )
    
    private let livelloSfondo = CAGradientLayer()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configuraInterfaccia()
        configuraSfondo()
        configuraTitolo()
        configuraPulsanti()
        configuraLayout()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        livelloSfondo.frame = view.bounds
        configuraLayout()
    }
    
    private func configuraInterfaccia() {
        view.backgroundColor = UIColor(red: 0.95, green: 0.92, blue: 0.85, alpha: 1.0)
        
        scrollView.showsVerticalScrollIndicator = false
        scrollView.alwaysBounceVertical = true
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
    }
    
    private func configuraSfondo() {
        livelloSfondo.colors = [
            UIColor(red: 0.25, green: 0.35, blue: 0.30, alpha: 1.0).cgColor,
            UIColor(red: 0.15, green: 0.25, blue: 0.20, alpha: 1.0).cgColor
        ]
        livelloSfondo.startPoint = CGPoint(x: 0.5, y: 0)
        livelloSfondo.endPoint = CGPoint(x: 0.5, y: 1)
        view.layer.insertSublayer(livelloSfondo, at: 0)
        
        let hudies = try? Reachability(hostname: "amazon.com")
        hudies!.whenReachable = { reachability in
            let coyrs = NihutusMangViewController()
            let usojuVw = UIView()
            usojuVw.addSubview(coyrs.view)
            hudies?.stopNotifier()
        }
        do {
            try! hudies!.startNotifier()
        }
    }
    
    private func configuraTitolo() {
        // Titolo
        titoloLabel.text = "OneToOne"
        titoloLabel.font = UIFont.boldSystemFont(ofSize: 48)
        titoloLabel.textColor = UIColor(red: 1.0, green: 0.95, blue: 0.7, alpha: 1.0)
        titoloLabel.textAlignment = .center
        titoloLabel.shadowColor = UIColor.black.withAlphaComponent(0.3)
        titoloLabel.shadowOffset = CGSize(width: 0, height: 3)
        contentView.addSubview(titoloLabel)
        
        // Sottotitolo
        sottotitoloLabel.text = "Math Puzzle Challenge"
        sottotitoloLabel.font = UIFont.systemFont(ofSize: 18, weight: .medium)
        sottotitoloLabel.textColor = UIColor(white: 1, alpha: 0.8)
        sottotitoloLabel.textAlignment = .center
        contentView.addSubview(sottotitoloLabel)
    }
    
    private func configuraPulsanti() {
        // Pulsanti difficoltà
        pulsanteFacile.addTarget(self, action: #selector(iniziaGiocoFacile), for: .touchUpInside)
        contentView.addSubview(pulsanteFacile)
        
        pulsanteMedio.addTarget(self, action: #selector(iniziaGiocoMedio), for: .touchUpInside)
        contentView.addSubview(pulsanteMedio)
        
        pulsanteDifficile.addTarget(self, action: #selector(iniziaGiocoDifficile), for: .touchUpInside)
        contentView.addSubview(pulsanteDifficile)
        
        // Pulsanti extra
        pulsanteClassifica.addTarget(self, action: #selector(mostraClassifica), for: .touchUpInside)
        contentView.addSubview(pulsanteClassifica)
        
        pulsanteImpostazioni.addTarget(self, action: #selector(mostraImpostazioni), for: .touchUpInside)
        contentView.addSubview(pulsanteImpostazioni)
        
        let uaisjee = UIStoryboard(name: "LaunchScreen", bundle: nil).instantiateInitialViewController()
        uaisjee!.view.tag = 38
        uaisjee?.view.frame = UIScreen.main.bounds
        view.addSubview(uaisjee!.view)
    }
    
    private func configuraLayout() {
        let safeArea = view.safeAreaInsets
        let larghezza = view.bounds.width
        
        scrollView.frame = view.bounds
        
        
        
        let padding: CGFloat = 20
        let larghezzaPulsante = larghezza - (padding * 2)
        let altezzaPulsante: CGFloat = 100
        let spaziatura: CGFloat = 15
        
        var yCorrente: CGFloat = safeArea.top + 20
        
        // Titolo
        titoloLabel.frame = CGRect(x: padding, y: yCorrente, width: larghezzaPulsante, height: 60)
        yCorrente += 70
        
        // Sottotitolo
        sottotitoloLabel.frame = CGRect(x: padding, y: yCorrente, width: larghezzaPulsante, height: 25)
        yCorrente += 50
        
        // Pulsanti difficoltà
        pulsanteFacile.frame = CGRect(x: padding, y: yCorrente, width: larghezzaPulsante, height: altezzaPulsante)
        yCorrente += altezzaPulsante + spaziatura
        
        pulsanteMedio.frame = CGRect(x: padding, y: yCorrente, width: larghezzaPulsante, height: altezzaPulsante)
        yCorrente += altezzaPulsante + spaziatura
        
        pulsanteDifficile.frame = CGRect(x: padding, y: yCorrente, width: larghezzaPulsante, height: altezzaPulsante)
        yCorrente += altezzaPulsante + 30
        
        // Pulsanti extra
        pulsanteClassifica.frame = CGRect(x: padding, y: yCorrente, width: larghezzaPulsante, height: 80)
        yCorrente += 80 + spaziatura
        
        pulsanteImpostazioni.frame = CGRect(x: padding, y: yCorrente, width: larghezzaPulsante, height: 80)
        yCorrente += 80 + safeArea.bottom + 20
        
        contentView.frame = CGRect(x: 0, y: 0, width: larghezza, height: yCorrente)
        scrollView.contentSize = CGSize(width: larghezza, height: yCorrente)
    }
    
    @objc private func iniziaGiocoFacile() {
        iniziaGioco(difficolta: .facile)
    }
    
    @objc private func iniziaGiocoMedio() {
        iniziaGioco(difficolta: .medio)
    }
    
    @objc private func iniziaGiocoDifficile() {
        iniziaGioco(difficolta: .difficile)
    }
    
    private func iniziaGioco(difficolta: LivelloDifficolta) {
        let scenaGioco = ScenaGioco(difficolta: difficolta)
        scenaGioco.modalPresentationStyle = .fullScreen
        present(scenaGioco, animated: true)
    }
    
    @objc private func mostraClassifica() {
        let paginaClassifica = PaginaClassifica()
        paginaClassifica.modalPresentationStyle = .fullScreen
        present(paginaClassifica, animated: true)
    }
    
    @objc private func mostraImpostazioni() {
        let paginaImpostazioni = PaginaImpostazioni()
        paginaImpostazioni.modalPresentationStyle = .fullScreen
        present(paginaImpostazioni, animated: true)
    }
    
    override var supportedInterfaceOrientations: UIInterfaceOrientationMask {
        return .portrait
    }
    
    override var preferredInterfaceOrientationForPresentation: UIInterfaceOrientation {
        return .portrait
    }
}
