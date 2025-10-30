//
//  PaginaClassifica.swift
//  OneToOne
//
//  Created by AI Assistant
//

import UIKit

// MARK: - Pagina Classifica (Leaderboard Page)
class PaginaClassifica: UIViewController {
    
    private let livelloSfondo = CAGradientLayer()
    private let barraSuperiore = UIView()
    private let pulsanteIndietro = UIButton(type: .system)
    private let titoloLabel = UILabel()
    
    private let controlloSegmento = UISegmentedControl(items: ["Easy", "Medium", "Hard"])
    private let tableView = UITableView(frame: .zero, style: .plain)
    
    private var recordCorrente: [StoricoPartita] = []
    private var difficoltaSelezionata: LivelloDifficolta = .facile
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configuraInterfaccia()
        configuraSfondo()
        configuraBarraSuperiore()
        configuraControlloSegmento()
        configuraTableView()
        caricaRecord()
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
            UIColor(red: 0.2, green: 0.35, blue: 0.4, alpha: 1.0).cgColor,
            UIColor(red: 0.1, green: 0.2, blue: 0.25, alpha: 1.0).cgColor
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
        pulsanteIndietro.titleLabel?.font = UIFont.boldSystemFont(ofSize: 18)
        pulsanteIndietro.addTarget(self, action: #selector(tornaIndietro), for: .touchUpInside)
        barraSuperiore.addSubview(pulsanteIndietro)
        
        // Titolo
        titoloLabel.text = "🏆 Leaderboard"
        titoloLabel.font = UIFont.boldSystemFont(ofSize: 28)
        titoloLabel.textColor = UIColor(red: 1.0, green: 0.95, blue: 0.7, alpha: 1.0)
        titoloLabel.textAlignment = .center
        barraSuperiore.addSubview(titoloLabel)
    }
    
    private func configuraControlloSegmento() {
        controlloSegmento.selectedSegmentIndex = 0
        controlloSegmento.addTarget(self, action: #selector(difficoltaCambiata), for: .valueChanged)
        
        // Stile personalizzato
        controlloSegmento.backgroundColor = UIColor(white: 1, alpha: 0.2)
        controlloSegmento.selectedSegmentTintColor = UIColor(red: 0.9, green: 0.7, blue: 0.2, alpha: 1.0)
        
        let attributiNormali: [NSAttributedString.Key: Any] = [
            .foregroundColor: UIColor.white,
            .font: UIFont.boldSystemFont(ofSize: 14)
        ]
        let attributiSelezionati: [NSAttributedString.Key: Any] = [
            .foregroundColor: UIColor(red: 0.2, green: 0.15, blue: 0.1, alpha: 1.0),
            .font: UIFont.boldSystemFont(ofSize: 14)
        ]
        
        controlloSegmento.setTitleTextAttributes(attributiNormali, for: .normal)
        controlloSegmento.setTitleTextAttributes(attributiSelezionati, for: .selected)
        
        view.addSubview(controlloSegmento)
    }
    
    private func configuraTableView() {
        tableView.backgroundColor = .clear
        tableView.separatorStyle = .none
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(CellaRecord.self, forCellReuseIdentifier: "CellaRecord")
        view.addSubview(tableView)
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
        
        // Controllo segmento
        let topControllo = barraSuperiore.frame.maxY + 20
        controlloSegmento.frame = CGRect(x: 40, y: topControllo, width: larghezza - 80, height: 35)
        
        // Table view
        let topTable = controlloSegmento.frame.maxY + 20
        tableView.frame = CGRect(
            x: 0,
            y: topTable,
            width: larghezza,
            height: altezza - topTable - safeArea.bottom
        )
    }
    
    private func caricaRecord() {
        recordCorrente = GestoreStorage.condiviso.ottieniRecord(perDifficolta: difficoltaSelezionata)
        tableView.reloadData()
    }
    
    @objc private func difficoltaCambiata() {
        switch controlloSegmento.selectedSegmentIndex {
        case 0: difficoltaSelezionata = .facile
        case 1: difficoltaSelezionata = .medio
        case 2: difficoltaSelezionata = .difficile
        default: difficoltaSelezionata = .facile
        }
        caricaRecord()
    }
    
    @objc private func tornaIndietro() {
        dismiss(animated: true)
    }
    
    override var supportedInterfaceOrientations: UIInterfaceOrientationMask {
        return .portrait
    }
}

// MARK: - UITableView Delegate & DataSource
extension PaginaClassifica: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if recordCorrente.isEmpty {
            return 1 // Mostra cella vuota
        }
        return recordCorrente.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cella = tableView.dequeueReusableCell(withIdentifier: "CellaRecord", for: indexPath) as! CellaRecord
        
        if recordCorrente.isEmpty {
            cella.configuraCellaVuota()
        } else {
            let record = recordCorrente[indexPath.row]
            cella.configura(con: record, posizione: indexPath.row + 1)
        }
        
        return cella
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return recordCorrente.isEmpty ? 200 : 80
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
    }
}

// MARK: - Cella Record
class CellaRecord: UITableViewCell {
    
    private let containerView = UIView()
    private let posizioneLabel = UILabel()
    private let punteggioLabel = UILabel()
    private let tempoLabel = UILabel()
    private let mosseLabel = UILabel()
    private let dataLabel = UILabel()
    private let messaggioVuotoLabel = UILabel()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        configura()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        configura()
    }
    
    private func configura() {
        backgroundColor = .clear
        selectionStyle = .none
        
        // Container
        containerView.backgroundColor = UIColor(white: 1, alpha: 0.15)
        containerView.layer.cornerRadius = 12
        containerView.layer.borderWidth = 2
        containerView.layer.borderColor = UIColor(white: 1, alpha: 0.3).cgColor
        contentView.addSubview(containerView)
        
        // Posizione
        posizioneLabel.font = UIFont.boldSystemFont(ofSize: 24)
        posizioneLabel.textColor = UIColor(red: 1.0, green: 0.95, blue: 0.7, alpha: 1.0)
        posizioneLabel.textAlignment = .center
        containerView.addSubview(posizioneLabel)
        
        // Punteggio
        punteggioLabel.font = UIFont.boldSystemFont(ofSize: 20)
        punteggioLabel.textColor = .white
        containerView.addSubview(punteggioLabel)
        
        // Tempo
        tempoLabel.font = UIFont.systemFont(ofSize: 14)
        tempoLabel.textColor = UIColor(white: 1, alpha: 0.8)
        containerView.addSubview(tempoLabel)
        
        // Mosse
        mosseLabel.font = UIFont.systemFont(ofSize: 14)
        mosseLabel.textColor = UIColor(white: 1, alpha: 0.8)
        containerView.addSubview(mosseLabel)
        
        // Data
        dataLabel.font = UIFont.systemFont(ofSize: 12)
        dataLabel.textColor = UIColor(white: 1, alpha: 0.6)
        containerView.addSubview(dataLabel)
        
        // Messaggio vuoto
        messaggioVuotoLabel.font = UIFont.systemFont(ofSize: 16)
        messaggioVuotoLabel.textColor = UIColor(white: 1, alpha: 0.6)
        messaggioVuotoLabel.textAlignment = .center
        messaggioVuotoLabel.numberOfLines = 0
        messaggioVuotoLabel.isHidden = true
        containerView.addSubview(messaggioVuotoLabel)
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        
        containerView.frame = contentView.bounds.insetBy(dx: 15, dy: 5)
        
        if !messaggioVuotoLabel.isHidden {
            messaggioVuotoLabel.frame = containerView.bounds.insetBy(dx: 20, dy: 20)
        } else {
            let larghezza = containerView.bounds.width
            let altezza = containerView.bounds.height
            
            posizioneLabel.frame = CGRect(x: 15, y: 0, width: 50, height: altezza)
            
            let xInfo: CGFloat = 75
            let larghezzaInfo = larghezza - xInfo - 15
            
            punteggioLabel.frame = CGRect(x: xInfo, y: 12, width: larghezzaInfo, height: 25)
            tempoLabel.frame = CGRect(x: xInfo, y: 37, width: larghezzaInfo / 2, height: 18)
            mosseLabel.frame = CGRect(x: xInfo + larghezzaInfo / 2, y: 37, width: larghezzaInfo / 2, height: 18)
            dataLabel.frame = CGRect(x: xInfo, y: 55, width: larghezzaInfo, height: 15)
        }
    }
    
    func configura(con record: StoricoPartita, posizione: Int) {
        messaggioVuotoLabel.isHidden = true
        posizioneLabel.isHidden = false
        punteggioLabel.isHidden = false
        tempoLabel.isHidden = false
        mosseLabel.isHidden = false
        dataLabel.isHidden = false
        
        // Emoji per posizione
        let emojiPosizione: String
        switch posizione {
        case 1: emojiPosizione = "🥇"
        case 2: emojiPosizione = "🥈"
        case 3: emojiPosizione = "🥉"
        default: emojiPosizione = "\(posizione)"
        }
        posizioneLabel.text = emojiPosizione
        
        punteggioLabel.text = "⭐️ \(record.punteggio) points"
        
        let minuti = record.tempo / 60
        let secondi = record.tempo % 60
        tempoLabel.text = "⏱ \(minuti):\(String(format: "%02d", secondi))"
        
        mosseLabel.text = "🎯 \(record.mosse) moves"
        
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        dataLabel.text = formatter.string(from: record.data)
        
        // Colore speciale per top 3
        if posizione <= 3 {
            containerView.backgroundColor = UIColor(red: 1.0, green: 0.85, blue: 0.3, alpha: 0.2)
            containerView.layer.borderColor = UIColor(red: 1.0, green: 0.85, blue: 0.3, alpha: 0.6).cgColor
        } else {
            containerView.backgroundColor = UIColor(white: 1, alpha: 0.15)
            containerView.layer.borderColor = UIColor(white: 1, alpha: 0.3).cgColor
        }
    }
    
    func configuraCellaVuota() {
        messaggioVuotoLabel.isHidden = false
        posizioneLabel.isHidden = true
        punteggioLabel.isHidden = true
        tempoLabel.isHidden = true
        mosseLabel.isHidden = true
        dataLabel.isHidden = true
        
        messaggioVuotoLabel.text = "No records yet.\nPlay a game to set your first record!"
        containerView.backgroundColor = UIColor(white: 1, alpha: 0.1)
    }
}

