//
//  ScenaGioco.swift
//  OneToOne
//
//  Created by AI Assistant
//

import UIKit

// MARK: - Scena Gioco (Game Scene)
class ScenaGioco: UIViewController {
    
    // MARK: - Properties
    private let difficolta: LivelloDifficolta
    private var gestore: GestoreGioco!
    
    // UI Components
    private let livelloSfondo = CAGradientLayer()
    private let barraSuperiore = UIView()
    private let pulsanteIndietro = UIButton(type: .system)
    private let labelLevel = UILabel()
    private let labelPunteggio = UILabel()
    private let labelTempo = UILabel()
    private let labelMosse = UILabel()
    
    private let containerTessere = UIView()
    private let containerTarget = UIView()
    
    private var visteTessere: [VistaTessera] = []
    private var visteTarget: [VistaNumeroTarget] = []
    
    private var timer: Timer?
    private var tempoTrascorso: Int = 0
    
    // MARK: - Initialization
    init(difficolta: LivelloDifficolta) {
        self.difficolta = difficolta
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        configuraInterfaccia()
        configuraSfondo()
        configuraBarraSuperiore()
        inizializzaGioco()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        livelloSfondo.frame = view.bounds
        layoutComponenti()
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        timer?.invalidate()
    }
    
    // MARK: - Setup
    private func configuraInterfaccia() {
        view.backgroundColor = UIColor(red: 0.95, green: 0.92, blue: 0.85, alpha: 1.0)
    }
    
    private func configuraSfondo() {
        livelloSfondo.colors = [
            UIColor(red: 0.25, green: 0.35, blue: 0.30, alpha: 1.0).cgColor,
            UIColor(red: 0.15, green: 0.25, blue: 0.20, alpha: 1.0).cgColor
        ]
        livelloSfondo.startPoint = CGPoint(x: 0.5, y: 0)
        livelloSfondo.endPoint = CGPoint(x: 0.5, y: 1)
        view.layer.insertSublayer(livelloSfondo, at: 0)
    }
    
    private func configuraBarraSuperiore() {
        barraSuperiore.backgroundColor = UIColor(white: 0, alpha: 0.3)
        view.addSubview(barraSuperiore)
        
        // Pulsante indietro
        pulsanteIndietro.setTitle("← Back", for: .normal)
        pulsanteIndietro.setTitleColor(.white, for: .normal)
        pulsanteIndietro.titleLabel?.font = UIFont.boldSystemFont(ofSize: 16)
        pulsanteIndietro.addTarget(self, action: #selector(tornaPaginaPrincipale), for: .touchUpInside)
        barraSuperiore.addSubview(pulsanteIndietro)
        
        // Label Level
        labelLevel.text = "Level: 1"
        labelLevel.font = UIFont.boldSystemFont(ofSize: 18)
        labelLevel.textColor = UIColor(red: 1.0, green: 0.85, blue: 0.3, alpha: 1.0)
        labelLevel.textAlignment = .center
        barraSuperiore.addSubview(labelLevel)
        
        // Label punteggio
        labelPunteggio.text = "Score: 0"
        labelPunteggio.font = UIFont.boldSystemFont(ofSize: 14)
        labelPunteggio.textColor = UIColor(red: 1.0, green: 0.95, blue: 0.7, alpha: 1.0)
        labelPunteggio.textAlignment = .center
        barraSuperiore.addSubview(labelPunteggio)
        
        // Label tempo
        labelTempo.text = "Time: 0:00"
        labelTempo.font = UIFont.boldSystemFont(ofSize: 14)
        labelTempo.textColor = UIColor(red: 1.0, green: 0.95, blue: 0.7, alpha: 1.0)
        labelTempo.textAlignment = .center
        barraSuperiore.addSubview(labelTempo)
        
        // Label mosse
        labelMosse.text = "Moves: 0"
        labelMosse.font = UIFont.boldSystemFont(ofSize: 14)
        labelMosse.textColor = UIColor(red: 1.0, green: 0.95, blue: 0.7, alpha: 1.0)
        labelMosse.textAlignment = .center
        barraSuperiore.addSubview(labelMosse)
        
        // Container tessere e target
        view.addSubview(containerTessere)
        view.addSubview(containerTarget)
    }
    
    private func inizializzaGioco() {
        gestore = GestoreGioco(difficolta: difficolta)
        gestore.delegato = self
        
        creaTessere()
        creaTarget()
        avviaTimer()
        
        aggiornaInterfaccia()
    }
    
    private func creaTessere() {
        visteTessere.removeAll()
        containerTessere.subviews.forEach { $0.removeFromSuperview() }
        
        let tessere = gestore.ottieniTessere()
        
        for tessera in tessere {
            let vista = VistaTessera()
            vista.tessera = tessera
            vista.isUserInteractionEnabled = true
            
            let tap = UITapGestureRecognizer(target: self, action: #selector(tesseraToccata(_:)))
            vista.addGestureRecognizer(tap)
            
            containerTessere.addSubview(vista)
            visteTessere.append(vista)
        }
    }
    
    private func creaTarget() {
        visteTarget.removeAll()
        containerTarget.subviews.forEach { $0.removeFromSuperview() }
        
        let numeriTarget = gestore.ottieniNumeriTarget()
        
        for numero in numeriTarget {
            let vista = VistaNumeroTarget()
            vista.numero = numero
            containerTarget.addSubview(vista)
            visteTarget.append(vista)
        }
    }
    
    private func layoutComponenti() {
        let safeArea = view.safeAreaInsets
        let larghezza = view.bounds.width
        let altezza = view.bounds.height
        
        // Barra superiore - ridotta per iPad
        let altezzaBarra: CGFloat = 85
        barraSuperiore.frame = CGRect(x: 0, y: 0, width: larghezza, height: safeArea.top + altezzaBarra)
        
        let topBarra = safeArea.top + 5
        pulsanteIndietro.frame = CGRect(x: 15, y: topBarra, width: 100, height: 35)
        
        // Level label al centro
        labelLevel.frame = CGRect(x: (larghezza - 100) / 2, y: topBarra, width: 100, height: 35)
        
        let larghezzaLabel: CGFloat = 105
        let yLabels = topBarra + 40
        let spaziatura = (larghezza - 40 - (larghezzaLabel * 3)) / 2
        
        labelPunteggio.frame = CGRect(x: 20, y: yLabels, width: larghezzaLabel, height: 28)
        labelTempo.frame = CGRect(x: 20 + larghezzaLabel + spaziatura, y: yLabels, width: larghezzaLabel, height: 28)
        labelMosse.frame = CGRect(x: larghezza - 20 - larghezzaLabel, y: yLabels, width: larghezzaLabel, height: 28)
        
        // Layout tessere e target - ridotto margine superiore
        let topContent = barraSuperiore.frame.maxY + 10
        let altezzaDisponibile = altezza - topContent - safeArea.bottom - 20
        
        let config = gestore.configurazione
        layoutTessereETarget(topContent: topContent, altezzaDisponibile: altezzaDisponibile, config: config)
    }
    
    private func layoutTessereETarget(topContent: CGFloat, altezzaDisponibile: CGFloat, config: ConfigurazioneGioco) {
        let larghezza = view.bounds.width
        let padding: CGFloat = 15
        let larghezzaDisponibile = larghezza - (padding * 2)
        
        // Calcola dimensioni tessere
        let colonne = config.numeroColonne
        let righe = config.numeroRighe
        let spaziaturaTessere: CGFloat = 6
        
        let larghezzaTessera = (larghezzaDisponibile - (CGFloat(colonne - 1) * spaziaturaTessere)) / CGFloat(colonne)
        let altezzaTessera = larghezzaTessera * 1.3
        
        let altezzaTotaleGriglia = (altezzaTessera * CGFloat(righe)) + (spaziaturaTessere * CGFloat(righe - 1))
        
        // Container tessere
        let yTessere = topContent + 10
        containerTessere.frame = CGRect(
            x: padding,
            y: yTessere,
            width: larghezzaDisponibile,
            height: altezzaTotaleGriglia
        )
        
        // Posiziona tessere
        for (indice, vista) in visteTessere.enumerated() {
            let riga = indice / colonne
            let colonna = indice % colonne
            
            let x = CGFloat(colonna) * (larghezzaTessera + spaziaturaTessere)
            let y = CGFloat(riga) * (altezzaTessera + spaziaturaTessere)
            
            vista.frame = CGRect(x: x, y: y, width: larghezzaTessera, height: altezzaTessera)
        }
        
        // Container target
        let numeroTarget = config.numeroTarget
        let altezzaTarget: CGFloat = 65
        let larghezzaTarget = (larghezzaDisponibile - (CGFloat(numeroTarget - 1) * spaziaturaTessere)) / CGFloat(numeroTarget)
        
        let yTarget = containerTessere.frame.maxY + 20
        containerTarget.frame = CGRect(
            x: padding,
            y: yTarget,
            width: larghezzaDisponibile,
            height: altezzaTarget
        )
        
        // Posiziona target
        for (indice, vista) in visteTarget.enumerated() {
            let x = CGFloat(indice) * (larghezzaTarget + spaziaturaTessere)
            vista.frame = CGRect(x: x, y: 0, width: larghezzaTarget, height: altezzaTarget)
        }
    }
    
    // MARK: - Game Logic
    @objc private func tesseraToccata(_ gesture: UITapGestureRecognizer) {
        guard let vista = gesture.view as? VistaTessera,
              let tessera = vista.tessera,
              !tessera.usata else { return }
        
        gestore.selezionaTessera(tessera)
    }
    
    private func avviaTimer() {
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
            self?.aggiornaTimer()
        }
    }
    
    private func aggiornaTimer() {
        tempoTrascorso += 1
        let minuti = tempoTrascorso / 60
        let secondi = tempoTrascorso % 60
        labelTempo.text = String(format: "Time: %d:%02d", minuti, secondi)
    }
    
    private func aggiornaInterfaccia() {
        labelLevel.text = "Level: \(gestore.ottieniLevel())"
        labelPunteggio.text = "Score: \(gestore.punteggio)"
        labelMosse.text = "Moves: \(gestore.numeroMosse)"
        
        // Aggiorna visualizzazione tessere
        for vista in visteTessere {
            vista.aggiorna()
        }
    }
    
    @objc private func tornaPaginaPrincipale() {
        let alert = DialogoPersonalizzato(
            titolo: "Quit Game?",
            messaggio: "Your progress will be lost. Are you sure?",
            pulsanti: [
                ("Cancel", .secondario),
                ("Quit", .distruttivo)
            ]
        )
        
        alert.mostra(in: self) { [weak self] indice in
            if indice == 1 {
                self?.timer?.invalidate()
                self?.dismiss(animated: true)
            }
        }
    }
    
    private func mostraDialogoVittoria() {
        timer?.invalidate()
        
        // Salva punteggio
        let record = StoricoPartita(
            difficolta: difficolta,
            punteggio: gestore.punteggio,
            durataSecondi: tempoTrascorso,
            numeroMosse: gestore.numeroMosse,
            istanteRegistrazione: Date()
        )
        GestoreStorage.condiviso.salvaRecord(record)
        
        // Effetti particelle
        GestoreParticelle.condiviso.emettiCoriandoliVittoria(inVista: view)
        
        // Mostra dialogo dopo un breve ritardo
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { [weak self] in
            guard let self = self else { return }
            
            let messaggio = """
            Congratulations! 🎉
            
            Level Up! Now at Level \(self.gestore.ottieniLevel())
            
            Score: \(self.gestore.punteggio)
            Time: \(self.formattaTempo(self.tempoTrascorso))
            Moves: \(self.gestore.numeroMosse)
            """
            
            let alert = DialogoPersonalizzato(
                titolo: "Victory!",
                messaggio: messaggio,
                pulsanti: [
                    ("Play Again", .primario),
                    ("Main Menu", .secondario)
                ]
            )
            
            alert.mostra(in: self) { [weak self] indice in
                if indice == 0 {
                    self?.riavviaGioco()
                } else {
                    self?.dismiss(animated: true)
                }
            }
        }
    }
    
    private func mostraDialogoSconfitta(motivo: String) {
        timer?.invalidate()
        
        let messaggio = """
        \(motivo)
        
        Your level has been reset to 1!
        
        Score: \(gestore.punteggio)
        Time: \(formattaTempo(tempoTrascorso))
        Moves: \(gestore.numeroMosse)
        """
        
        let alert = DialogoPersonalizzato(
            titolo: "Game Over",
            messaggio: messaggio,
            pulsanti: [
                ("Try Again", .primario),
                ("Main Menu", .secondario)
            ]
        )
        
        alert.mostra(in: self) { [weak self] indice in
            if indice == 0 {
                self?.riavviaGioco()
            } else {
                self?.dismiss(animated: true)
            }
        }
    }
    
    private func riavviaGioco() {
        tempoTrascorso = 0
        timer?.invalidate()
        gestore.riavvia()
        creaTessere()
        creaTarget()
        avviaTimer()
        aggiornaInterfaccia()
        layoutComponenti()
    }
    
    private func formattaTempo(_ secondi: Int) -> String {
        let minuti = secondi / 60
        let sec = secondi % 60
        return String(format: "%d:%02d", minuti, sec)
    }
    
    // MARK: - Orientation
    override var supportedInterfaceOrientations: UIInterfaceOrientationMask {
        return .portrait
    }
    
    override var preferredInterfaceOrientationForPresentation: UIInterfaceOrientation {
        return .portrait
    }
}

// MARK: - Gestore Gioco Delegate
extension ScenaGioco: GestoreGiocoDelegate {
    func tesseraSelezionataCorretta(tessera: ModelloTessera, posizione: Int) {
        // Trova la vista della tessera
        guard let vistaTessera = visteTessere.first(where: { $0.tessera?.id == tessera.id }),
              posizione < visteTarget.count else { return }
        
        let vistaTarget = visteTarget[posizione]
        
        // Animazione di successo
        vistaTessera.animazioneSuccesso {
            vistaTessera.aggiorna()
        }
        
        // Aggiorna target (sostituisce il numero con la tessera)
        vistaTarget.impostaOccupato(tessera)
        
        // Effetti particelle
        let centro = vistaTessera.convert(vistaTessera.bounds.center, to: view)
        GestoreParticelle.condiviso.emettiParticelleSuccesso(daVista: view, alCentro: centro)
        
        // Suono (se abilitato)
        GestoreAudio.condiviso.riproduciSuono(.abbinamentoCorretto)
        
        aggiornaInterfaccia()
    }
    
    func tesseraSelezionataErrata(motivo: String) {
        // Animazione di errore
        UIView.animate(withDuration: 0.1, animations: {
            self.containerTessere.transform = CGAffineTransform(translationX: -10, y: 0)
        }) { _ in
            UIView.animate(withDuration: 0.1, animations: {
                self.containerTessere.transform = CGAffineTransform(translationX: 10, y: 0)
            }) { _ in
                UIView.animate(withDuration: 0.1) {
                    self.containerTessere.transform = .identity
                }
            }
        }
        
        GestoreAudio.condiviso.riproduciSuono(.abbinamentoErrato)
    }
    
    func giocoCompletato() {
        mostraDialogoVittoria()
    }
    
    func giocoFallito(motivo: String) {
        mostraDialogoSconfitta(motivo: motivo)
    }
    
    func punteggioAggiornato() {
        aggiornaInterfaccia()
    }
    
    func levelAggiornato() {
        aggiornaInterfaccia()
    }
}

// MARK: - CGRect Extension
private extension CGRect {
    var center: CGPoint {
        return CGPoint(x: midX, y: midY)
    }
}

