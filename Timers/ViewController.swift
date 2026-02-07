//
//  ViewController.swift
//  Timers
//
//  Created by Melike on 7.02.2026.
//

import UIKit
import SnapKit

class ViewController: UIViewController {
    
    // MARK: - UI Elements
    private let timerLabel: UILabel = {
        let label = UILabel()
        label.text = "Time : 15"
        label.font = .systemFont(ofSize: 32, weight: .bold)
        label.textAlignment = .center
        return label
    }()
    
    private let startButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Start / Reset", for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 18, weight: .medium)
        return button
    }()
    
    // MARK: - Properties
    private var timer: Timer?
    private var remainingTime = 15

  
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .lightGray
        setupUI()
        startTimer()
        startButton.addTarget(self, action: #selector(startButtonTapped), for: .touchUpInside)
    }
    
    // MARK: - Setup
    private func setupUI() {
        view.addSubview(timerLabel)
        view.addSubview(startButton)
        
        timerLabel.snp.makeConstraints { make in
            make.center.equalToSuperview()
            make.width.equalTo(200)
            make.height.equalTo(50)
        }
        
        startButton.snp.makeConstraints{ make in
            make.top.equalTo(timerLabel.snp.bottom).offset(20)
            make.centerX.equalToSuperview()
        }
    }
    
    // MARK: - Timer
    
    private func startTimer() {
        timer?.invalidate()
        remainingTime = 15
        timerLabel.text = "Time : \(remainingTime)"
        timer = Timer.scheduledTimer(timeInterval: 1.0, target: self, selector: #selector(timerTick), userInfo: nil, repeats: true)
    }
    
    @objc private func timerTick() {
        remainingTime -= 1
        if remainingTime <= 0 {
            timer?.invalidate()
            timerLabel.text = "Time is over"
        } else {
            timerLabel.text = "Time : \(remainingTime)"
        }
    }
    
    
    // MARK: - Actions
    @objc private func startButtonTapped() {
        startTimer()
    }

}

